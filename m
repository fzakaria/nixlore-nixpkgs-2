From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnstake: init at 0.0.2
Date: Wed, 29 Sep 2021 14:33:14 +0000
Message-ID: <139869.rc718582762@nixpkgs.nixlore.dev>
In-Reply-To: <139869.patch.10b757e95009@nixpkgs.nixlore.dev>
References: <139869@nixpkgs.nixlore.dev> <139869.patch.10b757e95009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139869#discussion_r718582762
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32726,6 +32726,8 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) ApplicationServices;
>    };
>  
> +  dnstake = callPackage ../tools/networking/dnstake {};

```suggestion
  dnstake = callPackage ../tools/networking/dnstake { };
```
