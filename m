From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gickup: init at 0.10.18
Date: Wed, 16 Aug 2023 09:15:06 +0000
Message-ID: <249406.rc1295614137@nixpkgs.nixlore.dev>
In-Reply-To: <249406.patch.04e4ce949038@nixpkgs.nixlore.dev>
References: <249406@nixpkgs.nixlore.dev> <249406.patch.04e4ce949038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249406#discussion_r1295614137
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gickup/default.nix b/pkgs/tools/backup/gickup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cooperspencer";
> +    repo = "gickup";
> +    rev = "v${version}";
> +    sha256 = "sha256-tiQmb7bBWb99k23lS+d+YR14y4YeYPWqccl/2DLv7Dk=";
> +  };
> +
> +  vendorSha256 = "sha256-DWGrs/ZKMKgVfwU7W+dktLELbW9Co7cmDy9pWVP5p2w=";

```suggestion
  vendorHash = "sha256-DWGrs/ZKMKgVfwU7W+dktLELbW9Co7cmDy9pWVP5p2w=";
```
