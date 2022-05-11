From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Wed, 11 May 2022 16:50:47 +0000
Message-ID: <172009.rc870542693@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc869056820@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc869056820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r870542693
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_2.nix b/pkgs/servers/nosql/mongodb/v4_2.nix
> @@ -11,7 +11,9 @@ let
>  in buildMongoDB {
>    version = "4.2.19";
>    sha256 = "sha256-fngTHd+fSdHqiqQYOYS7o6P5eHybeZy3iNKkGzFmjTw=";
> -  patches =
> -    [ ./forget-build-dependencies-4-2.patch ]
> +  patches = [
> +    ./forget-build-dependencies-4-2.patch
> +    ./mongodb-4.4.1-gcc11.patch  # https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch

Done.
