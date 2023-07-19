From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] botan3: init at 3.1.1
Date: Wed, 19 Jul 2023 09:55:30 +0000
Message-ID: <244212.rc1267847506@nixpkgs.nixlore.dev>
In-Reply-To: <244212.patch.dc7750f63791@nixpkgs.nixlore.dev>
References: <244212@nixpkgs.nixlore.dev> <244212.patch.dc7750f63791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244212#discussion_r1267847506
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20292,6 +20292,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices Security;
>    };
>  
> +  botan3 = callPackage ../development/libraries/botan/3.0.nix {
> +    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
> +  };

```suggestion
  botan3 = callPackage ../development/libraries/botan/3.0.nix {  };
```
