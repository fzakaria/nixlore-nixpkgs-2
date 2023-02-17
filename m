From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: fix firefox
Date: Fri, 17 Feb 2023 13:02:12 +0000
Message-ID: <197899.rc1109777845@nixpkgs.nixlore.dev>
In-Reply-To: <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
References: <197899@nixpkgs.nixlore.dev> <197899.patch.7a2a84f74a48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197899#discussion_r1109777845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -105,6 +125,20 @@ let
> [...]
> +    aarch64-linux = "ubuntu-20.04-arm64";
> +    x86_64-darwin = "mac";
> +    aarch64-darwin = "mac-arm64";
> +  };
> +
> +  upstream_firefox = fetchzip {
> +    url =
> +      "https://playwright.azureedge.net/builds/firefox/${browser_revs.firefox}/firefox-${suffix}.zip";

```suggestion
    url = "https://playwright.azureedge.net/builds/firefox/${browser_revs.firefox}/firefox-${suffix}.zip";
```
