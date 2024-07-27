From: "vsharathchandra" <vsharathchandra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Sat, 27 Jul 2024 03:37:40 +0000
Message-ID: <219942.rc1693754432@nixpkgs.nixlore.dev>
In-Reply-To: <219942.rc1693475379@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.rc1693475379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1693754432
X-GitHub-Login: vsharathchandra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/druid/package.nix b/pkgs/by-name/dr/druid/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +        jar: "cp ${jar} $out/lib/"
> +      )
> +  );
> +
> +  installPhase = ''
> +    runHook preInstall
> +    echo $out
> +    mkdir -p $out

I accidentally reverted some of the changes mentioned by @illustris  which I had done earlier.
I am fixing it now.
