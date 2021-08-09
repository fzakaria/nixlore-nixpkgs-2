From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teip: init at 1.2.1
Date: Mon, 09 Aug 2021 05:51:35 +0000
Message-ID: <94094.rc684924141@nixpkgs.nixlore.dev>
In-Reply-To: <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
References: <94094@nixpkgs.nixlore.dev> <94094.patch.cbb5cbd8b28f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94094#discussion_r684924141
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/teip/default.nix b/pkgs/tools/misc/teip/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  cargoSha256 = "165f9dxggyfagl3pb84hbi898yrwhdbmx4z52fh393a3s965nwpn";
> +
> +  cargoPatches = [ ./Cargo.lock.patch ];
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +	# Disabling tests because criterion build was hanging for me
> +	# on Darwin

```suggestion
  # Disabling tests because criterion build was hanging for me
  # on Darwin
```
