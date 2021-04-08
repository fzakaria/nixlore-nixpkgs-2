From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: unstable-2020-11-22 -> 20210407-nightly
Date: Thu, 08 Apr 2021 08:07:47 +0000
Message-ID: <118712.rc609430049@nixpkgs.nixlore.dev>
In-Reply-To: <118712.patch.1618465939a9@nixpkgs.nixlore.dev>
References: <118712@nixpkgs.nixlore.dev> <118712.patch.1618465939a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118712#discussion_r609430049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -51,22 +54,23 @@ let
> [...]
> -    rev = "3bd8d8c84591f4d015ff9a47ddb478e55c231fda";
> -    sha256 = "13xf3685kir4p159hsxrqkj9p2lwgfp0n13h9zadslrd44l8b8j8";
> +    rev = "d2419fb99e567e3b260980694cc840a1a3b86922";
> +    sha256 = "4tVjrdDlrDPKzcbTYK9vRlzfC9tfvkD+D0aN19A8RWE=";
>      fetchSubmodules = true;
>    };
> -  cargoSha256 = "1ghjpyd3f5dqi6bblr6d2lihdschpyj5djfd1600hvb41x75lmhx";
> +  cargoSha256 = "sha256-OHbWgnlul9VfbPcMdzbuRJG59+myiukkzmnWohj5v2k=";

```suggestion
  cargoSha256 = "sha256-UaXeeuRuQk+CWF936mEAaWTjZuTSRPmxbQ/9E2oZIqg=";
```
