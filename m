From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Mon, 21 Feb 2022 17:52:33 +0000
Message-ID: <161140.rc811341567@nixpkgs.nixlore.dev>
In-Reply-To: <161140.rc811328579@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.rc811328579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r811341567
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -361,9 +361,11 @@ with pkgs;
> [...]
>    };
>  
> +  pridecat = callPackage ../tools/misc/pridecat { };
> +
>    proto-contrib = callPackage ../development/tools/proto-contrib { };
>  
> -  protoc-gen-doc = callPackage ../development/tools/protoc-gen-doc {};
> +  protoc-gen-doc = callPackage ../development/tools/protoc-gen-doc { };

I think this is the preferred formatting, but it is related. I'd still merge with that change if it were up to me, I think.
