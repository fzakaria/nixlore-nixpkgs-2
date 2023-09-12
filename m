From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orchard: init at 0.11.0
Date: Tue, 12 Sep 2023 15:10:01 +0000
Message-ID: <254729.rc1323193384@nixpkgs.nixlore.dev>
In-Reply-To: <254729.patch.3e81c4e05d3f@nixpkgs.nixlore.dev>
References: <254729@nixpkgs.nixlore.dev> <254729.patch.3e81c4e05d3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254729#discussion_r1323193384
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42238,4 +42238,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  orchard = callPackage ../applications/virtualization/orchard { };

How about switching to the new `by-name` mechanism (https://github.com/NixOS/nixpkgs/pull/237439)?
