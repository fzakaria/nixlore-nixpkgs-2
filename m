From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gickup: init at 0.10.18
Date: Wed, 16 Aug 2023 09:16:08 +0000
Message-ID: <249406.rc1295615424@nixpkgs.nixlore.dev>
In-Reply-To: <249406.patch.04e4ce949038@nixpkgs.nixlore.dev>
References: <249406@nixpkgs.nixlore.dev> <249406.patch.04e4ce949038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249406#discussion_r1295615424
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gickup/default.nix b/pkgs/tools/backup/gickup/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "sha256-tiQmb7bBWb99k23lS+d+YR14y4YeYPWqccl/2DLv7Dk=";
> +  };
> +
> +  vendorSha256 = "sha256-DWGrs/ZKMKgVfwU7W+dktLELbW9Co7cmDy9pWVP5p2w=";
> +
> +  meta = with lib; {
> +    description = "Backup all your repositories with Ease.";
> +    homepage = "https://github.com/cooperspencer/gickup";

Tools (e.g., `nix-update`) could pick up the changelog data and add it to the commit messages and the PR description for package updates.

```suggestion
    homepage = "https://github.com/cooperspencer/gickup";
    changelog = "https://github.com/cooperspencer/gickup/releases/tag/v${version}";
```
