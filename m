From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onlyoffice-documentserver: added aarch64-linux support
Date: Sat, 26 Aug 2023 22:53:28 +0000
Message-ID: <247769.rc1306574070@nixpkgs.nixlore.dev>
In-Reply-To: <247769.patch.7a570116181f@nixpkgs.nixlore.dev>
References: <247769@nixpkgs.nixlore.dev> <247769.patch.7a570116181f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247769#discussion_r1306574070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/onlyoffice-documentserver/default.nix b/pkgs/servers/onlyoffice-documentserver/default.nix
> @@ -12,27 +12,27 @@
> [...]
> -    x86_64-linux = rec {
> -      archSuffix = "amd64";
> -      url = "https://github.com/ONLYOFFICE/DocumentServer/releases/download/v${tag}/onlyoffice-documentserver_${archSuffix}.deb";
> -      hash = "sha256-60S8M1Y9BxuMxXGxEaxW82Va5lSnZZPfQnPq2ivTXdU=";
> +  lookup = {
> +    x86_64-linux = {
> +      fileSuffix = "amd64.deb";
> +      fileHash = "sha256-60S8M1Y9BxuMxXGxEaxW82Va5lSnZZPfQnPq2ivTXdU=";

```suggestion
      hash = "sha256-60S8M1Y9BxuMxXGxEaxW82Va5lSnZZPfQnPq2ivTXdU=";
```
