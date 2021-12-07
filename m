From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tuxedo Control Center
Date: Tue, 07 Dec 2021 19:11:57 +0000
Message-ID: <135841.rc764289352@nixpkgs.nixlore.dev>
In-Reply-To: <135841.patch.67b6d9ba7a25@nixpkgs.nixlore.dev>
References: <135841@nixpkgs.nixlore.dev> <135841.patch.67b6d9ba7a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135841#discussion_r764289352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-control-center/default.nix b/pkgs/os-specific/linux/tuxedo-control-center/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +    # (See https://github.com/angular/angular-cli/blob/1a39c5202a6fe159f8d7db85a1c186176240e437/packages/angular/cli/models/analytics.ts#L506)
> +    NG_CLI_ANALYTICS="false";
> +  };
> +
> +in
> +
> +stdenv.mkDerivation rec {
> +  name = "${baseName}-${version}";

```suggestion
  inherit pname version;
```
