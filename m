From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Tue, 10 May 2022 10:04:14 +0000
Message-ID: <172009.rc869056973@nixpkgs.nixlore.dev>
In-Reply-To: <172009.patch.b2a54e1d52f1@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.patch.b2a54e1d52f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r869056973
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_4.nix b/pkgs/servers/nosql/mongodb/v4_4.nix
> @@ -10,5 +10,6 @@ buildMongoDB {
>    sha256 = "sha256-ebg3R6P+tjRvizDzsl7mZzhTfqIaRJPfHBu0IfRvtS8=";
>    patches = [
>      ./forget-build-dependencies-4-4.patch
> +    ./mongodb-4.4.1-gcc11.patch # https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch

Here too.
