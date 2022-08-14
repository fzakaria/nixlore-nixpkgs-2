From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 17.1.4-51567 -> 18.0.0-53049
Date: Sun, 14 Aug 2022 00:07:48 +0000
Message-ID: <186121.rc945210571@nixpkgs.nixlore.dev>
In-Reply-To: <186121.patch.219c2c7942dc@nixpkgs.nixlore.dev>
References: <186121@nixpkgs.nixlore.dev> <186121.patch.219c2c7942dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186121#discussion_r945210571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/prl-tools/default.nix b/pkgs/os-specific/linux/prl-tools/default.nix
> @@ -25,14 +25,14 @@ assert (!libsOnly) -> kernel != null;
>  assert lib.elem stdenv.hostPlatform.system [ "x86_64-linux" "i686-linux" "aarch64-linux" ];

```suggestion
```
This should bet set in meta.platforms only and not prevent evaluation on other platforms.
