From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] innernet: init at 1.0.0
Date: Thu, 15 Apr 2021 16:26:34 +0000
Message-ID: <118007.rc614217053@nixpkgs.nixlore.dev>
In-Reply-To: <118007.patch.ddde2068a5f9@nixpkgs.nixlore.dev>
References: <118007@nixpkgs.nixlore.dev> <118007.patch.ddde2068a5f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118007#discussion_r614217053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5460,6 +5460,8 @@ in
>  
>    infamousPlugins = callPackage ../applications/audio/infamousPlugins { };
>  
> +  innernet = callPackage ../tools/networking/innernet { };

```suggestion
  innernet = callPackage ../tools/networking/innernet {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
