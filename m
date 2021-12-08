From: "JamesGuthrie" <JamesGuthrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] promscale: 0.6.2 -> 0.7.1
Date: Wed, 08 Dec 2021 13:39:51 +0000
Message-ID: <149609.rc764874348@nixpkgs.nixlore.dev>
In-Reply-To: <149609.rc764845674@nixpkgs.nixlore.dev>
References: <149609@nixpkgs.nixlore.dev> <149609.rc764845674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149609#discussion_r764874348
X-GitHub-Login: JamesGuthrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/promscale/default.nix b/pkgs/servers/monitoring/prometheus/promscale/default.nix
> @@ -29,6 +29,10 @@ buildGoModule rec {
>      fi
>    '';
>  
> +  patches = [
> +    ./0001-remove-jaeger-test-dep.patch
> +  ];
> +

I'm sorry, I don't understand this suggestion.
