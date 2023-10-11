From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 04:49:14 +0000
Message-ID: <260344.rc1354084745@nixpkgs.nixlore.dev>
In-Reply-To: <260344.patch.a8b796bdf53b@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev> <260344.patch.a8b796bdf53b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344#discussion_r1354084745
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42119,4 +42119,6 @@ with pkgs;
>    ssl-proxy = callPackage ../tools/networking/ssl-proxy { };
>  
>    code-maat = callPackage ../development/tools/code-maat {};
> +
> +  cowsql = callPackage ../development/libraries/cowsql {};

consider initializing this in `pkgs/by-name` (same for incus, which seems missing from `all-packages`)
