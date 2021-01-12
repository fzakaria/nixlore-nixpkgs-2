From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: explicitly mark broken for failed building apple packages
Date: Tue, 12 Jan 2021 14:51:37 +0000
Message-ID: <108651.rc555829761@nixpkgs.nixlore.dev>
In-Reply-To: <108651.patch.b9be1501fe61@nixpkgs.nixlore.dev>
References: <108651@nixpkgs.nixlore.dev> <108651.patch.b9be1501fe61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108651#discussion_r555829761
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/libauto/default.nix b/pkgs/os-specific/darwin/apple-source-releases/libauto/default.nix
> @@ -79,6 +79,8 @@ appleDerivation {
>    '';
>  
>    meta = {
> +    # libauro is only used by objc4/pure.nix , but objc4 is now using the impure approach, so we don't bother to fix this.

A small typo
```suggestion
    # libauto is only used by objc4/pure.nix , but objc4 is now using the impure approach, so we don't bother to fix this.
```
