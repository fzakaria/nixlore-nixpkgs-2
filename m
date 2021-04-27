From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic stdenv
Date: Tue, 27 Apr 2021 09:31:33 +0000
Message-ID: <120775.rc621037595@nixpkgs.nixlore.dev>
In-Reply-To: <120775.rc621035865@nixpkgs.nixlore.dev>
References: <120775@nixpkgs.nixlore.dev> <120775.rc621035865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120775#discussion_r621037595
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10304,6 +10304,9 @@ in
>    gcc9Stdenv = overrideCC gccStdenv buildPackages.gcc9;
>    gcc10Stdenv = overrideCC gccStdenv buildPackages.gcc10;
>  
> +  # This is not intented for use in nixpkgs but for providing a faster-running

Damnit xD
