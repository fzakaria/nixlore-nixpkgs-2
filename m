From: "snoord" <snoord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-docs: 0.13.0 -> 0.14.1
Date: Thu, 17 Jun 2021 07:40:39 +0000
Message-ID: <127180.rc653308805@nixpkgs.nixlore.dev>
In-Reply-To: <127180.rc653306501@nixpkgs.nixlore.dev>
References: <127180@nixpkgs.nixlore.dev> <127180.rc653306501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127180#discussion_r653308805
X-GitHub-Login: snoord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-docs/default.nix b/pkgs/applications/networking/cluster/terraform-docs/default.nix
> @@ -1,21 +1,21 @@
> [...]
> -  vendorSha256 = "sha256-qoZUgSSr7jsDVVPBUyfN5Uw4CnH9EnD/4tX+TCSNV0Q=";
> +  vendorSha256 = "sha256-IzmAlthE6SVvGHj72wrY1/KLehOv8Ck9VaTv5jMpt48=";
>  
>    subPackages = [ "." ];
>  
>    preBuild = ''
> -    buildFlagsArray+=("-ldflags" "-X main.version=${version}")
> +    buildFlagsArray+=("-ldflags" "-X github.com/terraform-docs/terraform-docs/internal/version.commit=${version}")

Fair call!
