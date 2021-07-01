From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kops: 1.20.1 -> 1.20.2
Date: Thu, 01 Jul 2021 03:12:29 +0000
Message-ID: <128801.rc661940288@nixpkgs.nixlore.dev>
In-Reply-To: <128801.rc661802096@nixpkgs.nixlore.dev>
References: <128801@nixpkgs.nixlore.dev> <128801.rc661802096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128801#discussion_r661940288
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
> @@ -65,7 +65,7 @@ rec {
>    };
>  
>    kops_1_20 = mkKops rec {
> -    version = "1.20.1";
> +    version = "1.20.2";
>      sha256 = "sha256-k6ODXbh7Bh+rBw6bjSNLxLY0fz7JLnrmJibnXz5qnSc=";

For some reason I had to use `nix-prefetch-github` to get (presumably) the correct hash... Both work on my machine somehow.
