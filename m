From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-ls: 0.7.0 -> 0.11.0, switch to buildGoModule
Date: Fri, 20 Nov 2020 15:35:50 +0000
Message-ID: <102563.rc527772895@nixpkgs.nixlore.dev>
In-Reply-To: <102563.rc527638794@nixpkgs.nixlore.dev>
References: <102563@nixpkgs.nixlore.dev> <102563.rc527638794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102563#discussion_r527772895
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/terraform-ls/default.nix b/pkgs/development/tools/misc/terraform-ls/default.nix
> @@ -1,18 +1,21 @@
> [...]
> -    sha256 = "1afdd1zs242nh1cync5ip1fbah34wc3gbsx3hwwiisc8yziwiq18";
> +    sha256 = "qtnrXQMN/bQb2041W1SkrUjL/G0B2Rc7zcIkDroxDoM=";
>    };
> +  vendorSha256 = "npoP7wfjDogA7w3m9eenXSZXYFOwfliCWjXcomlJC+0=";
>  
>    goPackagePath = "github.com/hashicorp/terraform-ls";
>  
> +  doCheck = false;

upstream has tests which fail in sandbox mode because they download stuff from releases.hashicorp.com
