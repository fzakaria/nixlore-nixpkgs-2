From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 4.10.3 -> 4.11.1
Date: Mon, 16 Nov 2020 22:09:50 +0000
Message-ID: <103954.r531828578@nixpkgs.nixlore.dev>
In-Reply-To: <103954@nixpkgs.nixlore.dev>
References: <103954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103954#pullrequestreview-531828578
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This fails to launch for me on NixOS, error:

```
[nix-shell:~/.cache/nixpkgs-review/pr-103954]$ slack 
/nix/store/4b85bq6m3qavcz5cvk6gmnnlgcghqqsc-slack-4.11.1/lib/slack/slack: error while loading shared libraries: libxkbcommon.so.0: cannot open shared object file: No such file or directory
```

Doesn't happen with `4.10.3`.
