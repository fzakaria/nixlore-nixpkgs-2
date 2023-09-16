From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 19:49:35 +0000
Message-ID: <253711.rc1328002758@nixpkgs.nixlore.dev>
In-Reply-To: <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.patch.5e6a8a643be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1328002758
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11015,6 +11015,8 @@ self: super: with self; {
>  
>    ratarmountcore = callPackage ../development/python-modules/ratarmountcore { inherit (pkgs) zstd; };
>  
> +  ratarmount = callPackage ../development/python-modules/ratarmount { };
> +

Can ratarmount be used as a library, or is it just ratarmountcore that works as a lib? If not, consider removing ratarmount from python-packages.
