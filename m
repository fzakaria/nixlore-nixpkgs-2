From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Sun, 08 May 2022 18:10:26 +0000
Message-ID: <172009.rc867524788@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc867428815@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc867428815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r867524788
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
> @@ -12,6 +12,6 @@ in buildMongoDB {
>    version = "4.0.27";
>    sha256 = "sha256-ct33mnK4pszhYM4Is7j0GZQRyi8i8Qmy0wcklyq5LjM=";
>    patches =
> -    [ ./forget-build-dependencies.patch ./mozjs-45_fix-3-byte-opcode.patch ]
> +    [ ./forget-build-dependencies.patch ./mozjs-45_fix-3-byte-opcode.patch ./mongodb-4.4.1-gcc11.patch ./mongodb-4.0-glibc-2.34.patch ] # https://github.com/NixOS/nixpkgs/issues/171928 https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-4.4.1-gcc11.patch https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-db/mongodb/files/mongodb-5.0.2-glibc-2.34.patch

Done for all items.
