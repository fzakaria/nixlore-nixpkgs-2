From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] enochecker-test: init at 0.9.0
Date: Fri, 16 Jun 2023 08:13:53 +0000
Message-ID: <237770.rc1231934515@nixpkgs.nixlore.dev>
In-Reply-To: <237770.patch.5de79e7e62e2@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev> <237770.patch.5de79e7e62e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770#discussion_r1231934515
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -565,6 +565,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) Security;
>    };
>  
> +  enochecker_test = with python3Packages; callPackage ../development/tools/enochecker_test { };

```suggestion
  enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };
```
