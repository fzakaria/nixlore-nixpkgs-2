From: "lugray" <lugray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google_cloud_sdk: 351.0.0 -> 360.0.0
Date: Mon, 18 Oct 2021 18:52:21 +0000
Message-ID: <141773.rc731221782@nixpkgs.nixlore.dev>
In-Reply-To: <141773.rc731220069@nixpkgs.nixlore.dev>
References: <141773@nixpkgs.nixlore.dev> <141773.rc731220069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141773#discussion_r731221782
X-GitHub-Login: lugray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -13,41 +13,41 @@ let
> [...]
>      };
>  
>      aarch64-linux = {
>        url = "${baseUrl}/${name}-linux-arm.tar.gz";
> -      sha256 = "0f6xrij2wbx57s4897bi12l9fz3flj1wyibbk7jjg0l5332h4yhr";
> +      sha256 = "1jk17fn3q1i625q1cdyxlvv58rw9ma7lwvngc04jqrccczsl1jqr";
>      };
>    }.${system};

I think you're looking for an improvement at the same time as the bump, which I'm happy to do, but I'm not quite sure exactly what you're looking for.  Would you mind pointing me in the direction of a derivation that has what you're looking for?
