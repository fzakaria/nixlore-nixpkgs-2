From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dosage: 2018.04.08 -> 2.17
Date: Tue, 03 Aug 2021 17:06:11 +0000
Message-ID: <132535.rc681946803@nixpkgs.nixlore.dev>
In-Reply-To: <132535.patch.f294048be408@nixpkgs.nixlore.dev>
References: <132535@nixpkgs.nixlore.dev> <132535.patch.f294048be408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132535#discussion_r681946803
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/dosage/default.nix b/pkgs/applications/graphics/dosage/default.nix
> @@ -24,5 +22,6 @@ python3Packages.buildPythonApplication rec {
>      description = "A comic strip downloader and archiver";
>      homepage = "https://dosage.rocks/";
>      license = lib.licenses.mit;
> +    maintainer = with lib.maintainers; [ toonn ];

```suggestion
    maintainers = with lib.maintainers; [ toonn ];
```
