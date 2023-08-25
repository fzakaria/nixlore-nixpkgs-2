From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lief, python3Packages.lief: 0.12.3 -> 0.13.2
Date: Fri, 25 Aug 2023 17:24:23 +0000
Message-ID: <251414.rc1305943571@nixpkgs.nixlore.dev>
In-Reply-To: <251414.patch.940264dc4cc7@nixpkgs.nixlore.dev>
References: <251414@nixpkgs.nixlore.dev> <251414.patch.940264dc4cc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251414#discussion_r1305943571
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -31,40 +33,23 @@ stdenv.mkDerivation rec {
> [...]
>  
>    meta = with lib; {
>      description = "Library to Instrument Executable Formats";
>      homepage = "https://lief.quarkslab.com/";
>      license = [ licenses.asl20 ];
>      platforms = with platforms; linux ++ darwin;
> -    maintainers = [ maintainers.lassulus ];
> +    maintainers = with maintainers; [ genericnerdyusername ];

I think this should be a separate commit!
