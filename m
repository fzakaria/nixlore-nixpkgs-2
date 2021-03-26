From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Fri, 26 Mar 2021 16:55:22 +0000
Message-ID: <117593.rc602449740@nixpkgs.nixlore.dev>
In-Reply-To: <117593.patch.90198ed989b2@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.patch.90198ed989b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r602449740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
> @@ -16,13 +16,14 @@ stdenv.mkDerivation {
> [...]
>  
>    meta = with lib; {
>      description = "C++11 library, utilities and python bindings for Linux kernel mode setting";
>      homepage = "https://github.com/tomba/kmsxx";
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ gnidorah ];
>      platforms = platforms.linux;
> +    broken = true; # marked broken 2021-03-26

Why got it marked broken?
