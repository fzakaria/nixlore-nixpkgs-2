From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-ec2-utils: 2.0 -> 2.1.0
Date: Sat, 26 Aug 2023 19:54:10 +0000
Message-ID: <249764.rc1306559294@nixpkgs.nixlore.dev>
In-Reply-To: <249764.patch.da11d3550792@nixpkgs.nixlore.dev>
References: <249764@nixpkgs.nixlore.dev> <249764.patch.da11d3550792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249764#discussion_r1306559294
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/amazon-ec2-utils/default.nix b/pkgs/tools/admin/amazon-ec2-utils/default.nix
> @@ -1,30 +1,33 @@
> [...]
> +
>  stdenv.mkDerivation rec {
>    pname = "amazon-ec2-utils";
> -  version = "2.0";
> +  version = "2.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "aws";

```suggestion
    owner = "amazonlinux";
```
