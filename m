From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcr: enable on darwin
Date: Tue, 11 May 2021 07:04:44 +0000
Message-ID: <122530.rc629899823@nixpkgs.nixlore.dev>
In-Reply-To: <122530.patch.4bb528424ef9@nixpkgs.nixlore.dev>
References: <122530@nixpkgs.nixlore.dev> <122530.patch.4bb528424ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122530#discussion_r629899823
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gcr/default.nix b/pkgs/development/libraries/gcr/default.nix
> @@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    meta = with lib; {
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.darwin;

Can we just use unix here?
