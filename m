From: "iAmMrinal0" <iAmMrinal0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google_cloud_sdk: 351.0.0 -> 360.0.0
Date: Mon, 18 Oct 2021 19:42:38 +0000
Message-ID: <141773.rc731259428@nixpkgs.nixlore.dev>
In-Reply-To: <141773.patch.b1bbecfd5183@nixpkgs.nixlore.dev>
References: <141773@nixpkgs.nixlore.dev> <141773.patch.b1bbecfd5183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141773#discussion_r731259428
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -13,41 +13,41 @@ let
> [...]
>  
>      aarch64-linux = {
>        url = "${baseUrl}/${name}-linux-arm.tar.gz";
> -      sha256 = "0f6xrij2wbx57s4897bi12l9fz3flj1wyibbk7jjg0l5332h4yhr";
> +      sha256 = "1jk17fn3q1i625q1cdyxlvv58rw9ma7lwvngc04jqrccczsl1jqr";
>      };
> -  }.${system};
> +  }.${system} or (throw "Unsopported system: ${system}");

slight typo:
```suggestion
  }.${system} or (throw "Unsupported system: ${system}");
```
