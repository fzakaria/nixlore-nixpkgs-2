From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cors-backdoor: init at 1.0.6
Date: Mon, 25 Jan 2021 09:37:01 +0000
Message-ID: <110748.c766685089@nixpkgs.nixlore.dev>
In-Reply-To: <110748@nixpkgs.nixlore.dev>
References: <110748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110748#issuecomment-766685089
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review fails:

```
HEAD is now at 40f27ff2bef Merge pull request #110545 from svanderburg/node2nix-update
$ nix-env -f /home/aengelen/.cache/nixpkgs-review/pr-110748-1/nixpkgs -qaP --xml --out-path --show-trace
error: stack overflow (possible infinite recursion)
```

but that seems like a problem with master, not with this PR in particular - possibly https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-766689376
