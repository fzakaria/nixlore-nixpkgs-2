From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q4wine: init at 1.3.13
Date: Tue, 19 Oct 2021 01:04:27 +0000
Message-ID: <142087.rc731417493@nixpkgs.nixlore.dev>
In-Reply-To: <142087.patch.096c956ef732@nixpkgs.nixlore.dev>
References: <142087@nixpkgs.nixlore.dev> <142087.patch.096c956ef732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142087#discussion_r731417493
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/q4wine/default.nix b/pkgs/applications/misc/q4wine/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, qtbase, qtsvg, qttools, wrapQtAppsHook
> +, icoutils # build and runtime deps.
> +, wget, fuseiso, wine, sudo, which # runtime deps.
> +}:
> +
> +mkDerivation rec {
> +  pname = "q4wine";
> +  version = "v1.3.13";

```suggestion
  version = "1.3.13";
```
