From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-get: init at version 0.5.0
Date: Tue, 14 Feb 2023 12:41:44 +0000
Message-ID: <198411.rc1105767787@nixpkgs.nixlore.dev>
In-Reply-To: <198411.patch.0ee523cf5675@nixpkgs.nixlore.dev>
References: <198411@nixpkgs.nixlore.dev> <198411.patch.0ee523cf5675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198411#discussion_r1105767787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-get/default.nix b/pkgs/applications/version-management/git-and-tools/git-get/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "BantFytvr+grCZjUME9Hm3k+8c+NcNYnKuagrUrQOww=";
> +  };
> +  vendorSha256 = "C+XOjMDMFneKJNeBh0KWPx8yM7XiiIpTlc2daSfhZhY=";
> +
> +  doCheck = true;
> +  checkInputs = [ pkgs.git ];
> +  preCheck = ''
> +    export HOME=`mktemp -d`

```suggestion
    export HOME=$(mktemp -d)
```
