From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evmdis: 2018-03-23 -> unstable-2022-05-09
Date: Wed, 28 Dec 2022 09:58:21 +0000
Message-ID: <206416.rc1058221562@nixpkgs.nixlore.dev>
In-Reply-To: <206416.patch.b8abee82d678@nixpkgs.nixlore.dev>
References: <206416@nixpkgs.nixlore.dev> <206416.patch.b8abee82d678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206416#discussion_r1058221562
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/evmdis/default.nix b/pkgs/development/tools/analysis/evmdis/default.nix
> @@ -1,17 +1,24 @@
> [...]
> +    rev = "7fad4fbee443262839ce9f88111b417801163086";
> +    hash = "sha256-jfbjXoGT8RtwLlqX13kcKdiFlhrVwA7Ems6abGJVRbA=";
>    };
>  
> +  vendorHash = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  preBuild = ''
> +    cp ${./go.mod} go.mod

Why is this needed? A comment explaining it could be nice.
