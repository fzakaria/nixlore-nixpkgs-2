From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: added aarch64-linux support
Date: Sat, 26 Aug 2023 22:53:32 +0000
Message-ID: <247769.rc1306574074@nixpkgs.nixlore.dev>
In-Reply-To: <247769.patch.7a570116181f@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev> <247769.patch.7a570116181f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769#discussion_r1306574074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -12,27 +12,27 @@
> [...]
>      };
> -    aarch64-linux = rec {
> -      archSuffix = "arm64";
> -      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
> -      hash = "sha256-z2Mp9q+KLpQLG3tVUZaD3jMYoRAXoq7s5wUhNnckTDg=";
> +    aarch64-linux = {
> +      fileSuffix = "arm64.deb";
> +      fileHash = "sha256-z2Mp9q+KLpQLG3tVUZaD3jMYoRAXoq7s5wUhNnckTDg=";

```suggestion
      hash = "sha256-z2Mp9q+KLpQLG3tVUZaD3jMYoRAXoq7s5wUhNnckTDg=";
```
