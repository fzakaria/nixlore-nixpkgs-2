From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Add list-generations
Date: Sun, 10 Sep 2023 12:26:20 +0000
Message-ID: <250501.rc1320760853@nixpkgs.nixlore.dev>
In-Reply-To: <250501.patch.cc625486c488@nixpkgs.nixlore.dev>
References: <250501@nixpkgs.nixlore.dev> <250501.patch.cc625486c488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250501#discussion_r1320760853
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8 b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.8
> @@ -10,7 +10,7 @@
>  .Sh SYNOPSIS
>  .Nm
>  .Bro
> -.Cm switch | boot | test | build | dry-build | dry-activate | edit | build-vm | build-vm-with-bootloader
> +.Cm switch | boot | test | build | dry-build | dry-activate | edit | build-vm | build-vm-with-bootloader | list-generations Op Fl -json

I'm not experienced at all with manpages writing, but for sure this shouldn't be this:

```suggestion
.Cm switch | boot | test | build | dry-build | dry-activate | edit | build-vm | build-vm-with-bootloader | list-generations Op Fl --json
```

?
