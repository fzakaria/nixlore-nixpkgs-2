From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hbase: 0.98.24 -> 2.4.11, spark & hadoop: improve interoperability
Date: Fri, 15 Apr 2022 15:52:46 +0000
Message-ID: <166135.rc851345341@nixpkgs.nixlore.dev>
In-Reply-To: <166135.patch.74c684c5b3da@nixpkgs.nixlore.dev>
References: <166135@nixpkgs.nixlore.dev> <166135.patch.74c684c5b3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166135#discussion_r851345341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -17,6 +17,8 @@
>  , openssl
>  , glibc
>  , nixosTests
> +, sparkSupport ? true

Also about the other flags: If they are true by default. Is there a usecase where you want to disable the feature and is that likely to be used? If it is just a nice to have we don't really need them and less complexity is always great, especially if it is not well tested.
