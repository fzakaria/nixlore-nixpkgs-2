From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add notifier configs to grafana provisioning
Date: Wed, 03 Mar 2021 19:05:56 +0000
Message-ID: <110942.c789982392@nixpkgs.nixlore.dev>
In-Reply-To: <110942@nixpkgs.nixlore.dev>
References: <110942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110942#issuecomment-789982392
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke the build for me:

```
builder for '/nix/store/wbwsdbqjk9l0flwwzigka4dpbgs7vyal-grafana-provisioning.drv' failed with exit code 1; last 1 log lines:
  ln: failed to create symbolic link '/nix/store/rdl0pzjyxv27gm4ps93wnc3r6bsya3ks-grafana-provisioning/notifiers/notifier.yaml': No such file or directory
```

The target directory for the symlink is not created.
I will push a fix to master since this is trivial.
