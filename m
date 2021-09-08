From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htmlq: init at 0.2.0
Date: Wed, 08 Sep 2021 05:38:49 +0000
Message-ID: <137064.rc704062433@nixpkgs.nixlore.dev>
In-Reply-To: <137064.patch.29d262cf7faa@nixpkgs.nixlore.dev>
References: <137064@nixpkgs.nixlore.dev> <137064.patch.29d262cf7faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137064#discussion_r704062433
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5973,6 +5973,10 @@ with pkgs;
>  
>    html-proofer = callPackage ../tools/misc/html-proofer { };
>  
> +  htmlq = callPackage ../development/tools/htmlq {
> +    inherit (pkgs.darwin.apple_sdk.frameworks) Security;

```suggestion
    inherit (darwin.apple_sdk.frameworks) Security;
```

I think `pkgs` is not required.
