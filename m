From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: translate manpages to mdoc
Date: Tue, 31 Jan 2023 18:34:08 +0000
Message-ID: <213256.rc1092333259@nixpkgs.nixlore.dev>
In-Reply-To: <213256.rc1091822686@nixpkgs.nixlore.dev>
References: <213256@nixpkgs.nixlore.dev> <213256.rc1091822686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213256#discussion_r1092333259
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/manpages/nixos-rebuild.8 b/nixos/doc/manual/manpages/nixos-rebuild.8
> @@ -0,0 +1,454 @@
> [...]
> +.Nd reconfigure a NixOS machine
> +.
> +.
> +.
> +.Sh SYNOPSIS
> +.Nm
> +.Bro
> +.Cm switch | boot | test | build | dry-build | dry-activate | edit | build-vm | build-vm-with-bootloader

haven't found a good way to do that. Bro seems to entirely inhibit newlines, and putting down literal `{}`, while possible, doesn't seem that great :(
