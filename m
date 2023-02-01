From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripunzip: init at 1.1.0
Date: Wed, 01 Feb 2023 19:32:52 +0000
Message-ID: <214029.rc1093650147@nixpkgs.nixlore.dev>
In-Reply-To: <214029@nixpkgs.nixlore.dev>
References: <214029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214029#discussion_r1093650147
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
> @@ -51,6 +51,8 @@ with pkgs;
>  
>    php = recurseIntoAttrs (callPackages ./php {});
>  
> +  ripunzip = callPackages ../build-support/fetchzip/tests.nix { unzip = ripunzip; };

This is not a "core" functionality, it should not here. I'm going to rework this.
