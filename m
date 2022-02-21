From: "Lunarequest" <Lunarequest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Mon, 21 Feb 2022 12:54:45 +0000
Message-ID: <161140.rc811101242@nixpkgs.nixlore.dev>
In-Reply-To: <161140.rc811080829@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.rc811080829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r811101242
X-GitHub-Login: Lunarequest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -361,7 +361,9 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> -  proto-contrib = callPackage ../development/tools/proto-contrib { };
> +  pridecat = callPackage ../tools/misc/pridecat { };
> +
> +  proto-contrib = callPackage ../development/tools/proto-contrib {};

ah my bad, it was an accident
