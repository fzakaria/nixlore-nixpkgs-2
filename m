From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixelfed: 0.11.5 -> 0.11.6
Date: Thu, 18 May 2023 20:59:50 +0000
Message-ID: <231911.rc1198298198@nixpkgs.nixlore.dev>
In-Reply-To: <231911.patch.9f1a8f1ed14d@nixpkgs.nixlore.dev>
References: <231911@nixpkgs.nixlore.dev> <231911.patch.9f1a8f1ed14d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231911#discussion_r1198298198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pixelfed/update.sh b/pkgs/servers/web-apps/pixelfed/update.sh
> @@ -0,0 +1,37 @@
> [...]
> +sed -e "s/version =.*;/version = \"$TARGET_VERSION\";/g" \
> +    -e "s/sha256 =.*;/sha256 = \"$SHA256\";/g" \
> +    -i ./default.nix
> +
> +cd ../../../..
> +nix-build -A pixelfed
> +
> +exit $?

```suggestion
```
that's redundant
