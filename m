From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gotify: refactor, use nix-update
Date: Thu, 07 Sep 2023 05:34:21 +0000
Message-ID: <253605.rc1318102821@nixpkgs.nixlore.dev>
In-Reply-To: <253605.patch.0c8177601d42@nixpkgs.nixlore.dev>
References: <253605@nixpkgs.nixlore.dev> <253605.patch.0c8177601d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253605#discussion_r1318102821
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/default.nix b/pkgs/servers/gotify/default.nix
> @@ -26,7 +27,7 @@ buildGoModule rec {
>    #   server[780]: stat /var/lib/private/ui/build/index.html: no such file or directory
>    allowGoReference = true;
>  
> -  vendorSha256 = import ./vendor-sha.nix;
> +  vendorSha256 = "sha256-TxxiyfWzlzQ2R2hgeBzB11FIiOz5rIBfaIm15DQ+dL0=";

```suggestion
  vendorHash = "sha256-TxxiyfWzlzQ2R2hgeBzB11FIiOz5rIBfaIm15DQ+dL0=";
```
