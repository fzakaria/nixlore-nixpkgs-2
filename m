From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.5.0 -> 2.6.1
Date: Tue, 14 Feb 2023 17:16:17 +0000
Message-ID: <213990.rc1106122685@nixpkgs.nixlore.dev>
In-Reply-To: <213990.patch.2c102088fad9@nixpkgs.nixlore.dev>
References: <213990@nixpkgs.nixlore.dev> <213990.patch.2c102088fad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213990#discussion_r1106122685
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
> @@ -10,14 +10,14 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "cryptsetup";
> -  version = "2.5.0";
> +  version = "2.6.0";

2.6.1 is available https://gitlab.com/cryptsetup/cryptsetup/-/tags/v2.6.1
