From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rathole: init at 0.4.3
Date: Wed, 17 Aug 2022 17:22:35 +0000
Message-ID: <185388.rc948231431@nixpkgs.nixlore.dev>
In-Reply-To: <185388.patch.e5cc482c7f8b@nixpkgs.nixlore.dev>
References: <185388@nixpkgs.nixlore.dev> <185388.patch.e5cc482c7f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185388#discussion_r948231431
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16524,6 +16524,10 @@ with pkgs;
>  
>    ran = callPackage ../servers/http/ran { };
>  
> +  rathole = callPackage ../tools/networking/rathole {
> +    inherit (darwin.apple_sdk.frameworks) Security CoreServices;

```suggestion
    inherit (darwin.apple_sdk.frameworks) CoreServices;
```
