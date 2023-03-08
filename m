From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-language-go: init at 3.53.1
Date: Wed, 08 Mar 2023 11:20:15 +0000
Message-ID: <214012.rc1129281087@nixpkgs.nixlore.dev>
In-Reply-To: <214012.patch.27b677f1075a@nixpkgs.nixlore.dev>
References: <214012@nixpkgs.nixlore.dev> <214012.patch.27b677f1075a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214012#discussion_r1129281087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix b/pkgs/tools/admin/pulumi-packages/pulumi-language-go.nix
> @@ -0,0 +1,23 @@
> +{ lib
> +, buildGoModule
> +, pulumi
> +}:
> +buildGoModule rec {
> +  inherit (pulumi) version src sdkVendorHash;
> +
> +  pname = "pulumi-language-go";

```suggestion
  pname = "pulumi-language-go";
  inherit (pulumi) version src;
```
