From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] graalvmCEPackages.{js,python,wasm,ruby,llvm}-installable-svm: init at 22.3.1
Date: Tue, 14 Feb 2023 16:19:53 +0000
Message-ID: <216228.rc1106052504@nixpkgs.nixlore.dev>
In-Reply-To: <216228.patch.cce466a58273@nixpkgs.nixlore.dev>
References: <216228@nixpkgs.nixlore.dev> <216228.patch.cce466a58273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216228#discussion_r1106052504
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/graalvm/community-edition/default.nix b/pkgs/development/compilers/graalvm/community-edition/default.nix
> @@ -30,12 +31,48 @@ rec {
>      products = [ native-image-installable-svm-java11 ];
>    };
>  
> +  # Mostly available for testing, do not expose in all-packages

```suggestion
  # Mostly available for testing, not to be exposed at the top level
```
