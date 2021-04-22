From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zellij: init at 0.5.1
Date: Thu, 22 Apr 2021 00:19:30 +0000
Message-ID: <120101.rc617977768@nixpkgs.nixlore.dev>
In-Reply-To: <120101.patch.213539373080@nixpkgs.nixlore.dev>
References: <120101@nixpkgs.nixlore.dev> <120101.patch.213539373080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120101#discussion_r617977768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9716,6 +9716,11 @@ in
>  
>    zdelta = callPackage ../tools/compression/zdelta { };
>  
> +  zellij = callPackage ../tools/misc/zellij {
> +    inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
> +    inherit (darwin) libiconv;

```suggestion
```
