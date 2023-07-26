From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Wed, 26 Jul 2023 12:29:08 +0000
Message-ID: <207766.rc1274884419@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#discussion_r1274884419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -0,0 +1,175 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $libExecPath
> +    unzip -d $libExecPath out/Release/dist.zip
> +  '';
> +
> +  requiredSystemFeatures = [ "big-parallel" ];
> +#} // lib.optionalAttrs (lib.versionOlder info.version "22") {
> +#  NODE_OPTIONS = "--openssl-legacy-provider";

```suggestion
```
