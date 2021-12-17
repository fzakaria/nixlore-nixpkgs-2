From: "dimas-cyriaco" <dimas-cyriaco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty crashes on start
Date: Fri, 17 Dec 2021 15:00:24 +0000
Message-ID: <136123.c996787668@nixpkgs.nixlore.dev>
In-Reply-To: <136123@nixpkgs.nixlore.dev>
References: <136123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136123#issuecomment-996787668
X-GitHub-Login: dimas-cyriaco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got the same problem on a fresh install of PopOS:

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.5-76051505-generic, Pop!_OS, 21.10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixpkgs-22.05pre338661.3c52ea8c921"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

It works fine when installed via the normal package manager.
