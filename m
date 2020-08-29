From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-http: init at 0.2.0
Date: Sat, 29 Aug 2020 06:37:17 +0000
Message-ID: <96537.rc479615839@nixpkgs.nixlore.dev>
In-Reply-To: <96537.patch.73da67e5c1a2@nixpkgs.nixlore.dev>
References: <96537@nixpkgs.nixlore.dev> <96537.patch.73da67e5c1a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96537#discussion_r479615839
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -985,6 +985,8 @@ in
>  
>    dpt-rp1-py = callPackage ../tools/misc/dpt-rp1-py { };
>  
> +  dot-http = callPackage ../development/tools/dot-http { };

```suggestion
  dot-http = callPackage ../development/tools/dot-http {
    inherit (darwin.apple_sdk.frameworks) Security;
  };
```
