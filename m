From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procmail: 3.22 -> 3.24
Date: Sun, 11 Sep 2022 16:05:21 +0000
Message-ID: <189522.rc967851723@nixpkgs.nixlore.dev>
In-Reply-To: <189522.rc962325842@nixpkgs.nixlore.dev>
References: <189522@nixpkgs.nixlore.dev> <189522.rc962325842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189522#discussion_r967851723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/procmail/default.nix b/pkgs/applications/misc/procmail/default.nix
> @@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Mail processing and filtering utility";
> -    homepage = "http://www.procmail.org/";
> +    homepage = "https://github.com/BuGlessRB/procmail";

There is no way to indicate this. If we you want to use another sendmail add it to your path instead.

If the package just needs to be in PATH and is flexible then we might not even wrap it by default.
