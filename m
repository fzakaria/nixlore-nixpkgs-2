From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitui: 0.11.0 -> 0.12.0
Date: Thu, 04 Mar 2021 23:45:15 +0000
Message-ID: <115152.rc587916049@nixpkgs.nixlore.dev>
In-Reply-To: <115152.patch.eb8f818198eb@nixpkgs.nixlore.dev>
References: <115152@nixpkgs.nixlore.dev> <115152.patch.eb8f818198eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115152#discussion_r587916049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4732,7 +4732,8 @@ in
>  
>    gitui = callPackage ../applications/version-management/git-and-tools/gitui {
>      inherit (darwin.apple_sdk.frameworks) Security AppKit;
> -    inherit (pkgs) openssl perl;
> +    openssl = openssl;
> +    perl = perl;

```suggestion
```
