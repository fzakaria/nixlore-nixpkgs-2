From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Mon, 21 Feb 2022 20:34:25 +0000
Message-ID: <159964.c1047212638@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-1047212638
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @bikallem did you find any resolution / work around for this issue at all?

I am experiencing the same.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.10, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(root): `"home-manager, nixos, nixos-unstable-small"`
 - channels(local): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
