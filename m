From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fluffychat failed to build
Date: Mon, 19 Dec 2022 14:21:48 +0000
Message-ID: <196803.c1357747287@nixpkgs.nixlore.dev>
In-Reply-To: <196803@nixpkgs.nixlore.dev>
References: <196803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196803#issuecomment-1357747287
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same error as @baduhai , looks like Flutter is not pinned as one of the inputs.

At least the error is deterministic!

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.12, NixOS, 23.05 (Stoat), 23.05pre435044.0f5996b524c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(pmarreck): `""`
 - channels(root): `"nixos, nixos-hardware, nixos-master, nixos-stable-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
