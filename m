From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-gpib: init at 4.3.6
Date: Thu, 03 Aug 2023 05:11:01 +0000
Message-ID: <245677.rc1282650291@nixpkgs.nixlore.dev>
In-Reply-To: <245677.rc1282628207@nixpkgs.nixlore.dev>
References: <245677@nixpkgs.nixlore.dev> <245677.rc1282628207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245677#discussion_r1282650291
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/linux-gpib/kernel.nix b/pkgs/applications/science/electronics/linux-gpib/kernel.nix
> @@ -0,0 +1,45 @@
> [...]
> +, pahole
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "linux-gpib-kernel";
> +  version = "4.3.6";
> +
> +  src = fetchurl {

Your suggestions are very much welcome
