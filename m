From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic stdenv
Date: Mon, 26 Apr 2021 22:07:28 +0000
Message-ID: <120775.rc620683686@nixpkgs.nixlore.dev>
In-Reply-To: <120775.patch.7d1c862b55cc@nixpkgs.nixlore.dev>
References: <120775@nixpkgs.nixlore.dev> <120775.patch.7d1c862b55cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120775#discussion_r620683686
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10304,6 +10304,9 @@ in
>    gcc9Stdenv = overrideCC gccStdenv buildPackages.gcc9;
>    gcc10Stdenv = overrideCC gccStdenv buildPackages.gcc10;
>  
> +  # This is not indented for packages in nixpkgs, but for providing a

"indented" -> "intended"?
