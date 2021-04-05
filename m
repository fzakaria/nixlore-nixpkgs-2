From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [WIP] Lomiri DE
Date: Mon, 05 Apr 2021 22:54:45 +0000
Message-ID: <108366.rc607380005@nixpkgs.nixlore.dev>
In-Reply-To: <108366.patch.7d782633cbc4@nixpkgs.nixlore.dev>
References: <108366@nixpkgs.nixlore.dev> <108366.patch.7d782633cbc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108366#discussion_r607380005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/libusermetrics/default.nix b/pkgs/desktops/lomiri/libusermetrics/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, qtbase, qtxmlpatterns, libapparmor, gsettings-qt, click, qdjango, libqtdbustest
> +# click-ubuntu dependencies
> +, json-glib
> +}:
> +
> +mkDerivation rec {
> +  pname = "libusermetrics-unstable";
> +  version = "2019-01-01";

```suggestion
  pname = "libusermetrics";
  version = "unstable-2019-01-01";
```
