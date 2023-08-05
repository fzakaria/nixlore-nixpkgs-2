From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Sat, 05 Aug 2023 21:51:45 +0000
Message-ID: <247357.c1666617993@nixpkgs.nixlore.dev>
In-Reply-To: <247357@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#issuecomment-1666617993
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~works for me:~

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(user): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/p2h0d2k7r835bp1dwy3hxzfzd74wywbg-source`
 ```

--- 

Never mind I copy/pasted the wrong PR. Same error as above.
