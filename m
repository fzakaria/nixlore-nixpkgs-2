From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-exts/ms-dotnettools-csharp: Init at 1.23.2
Date: Wed, 24 Feb 2021 06:52:59 +0000
Message-ID: <100181.rc581672987@nixpkgs.nixlore.dev>
In-Reply-To: <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
References: <100181@nixpkgs.nixlore.dev> <100181.patch.3752605627e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100181#discussion_r581672987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/default.nix b/pkgs/misc/vscode-extensions/ms-dotnettools-csharp/default.nix
> @@ -0,0 +1,141 @@
> [...]
> +      in
> +      {
> +        inherit name arch platform;
> +        installPath = v.installPath;
> +        binaries = v.binaries;
> +        bin-src = fetchurl {
> +          urls = v.urls;
> +          sha256 = v.sha256;

```suggestion
          inherit (v) sha256;
```
