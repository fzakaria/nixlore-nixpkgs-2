From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcui: init at 0.1.1
Date: Sat, 27 Jun 2020 20:15:42 +0000
Message-ID: <91627.rc446563289@nixpkgs.nixlore.dev>
In-Reply-To: <91627.patch.3569a3863be7@nixpkgs.nixlore.dev>
References: <91627@nixpkgs.nixlore.dev> <91627.patch.3569a3863be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91627#discussion_r446563289
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ddcui/default.nix b/pkgs/applications/misc/ddcui/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pkg-config
> +, wrapQtAppsHook
> +, qtbase
> +, qttools
> +, ddcutil
> +}:
> +
> +stdenv.mkDerivation rec {

```suggestion
mkDerivation rec {
```
Using `mkDerivation` directly as an input will pickup the version from Qt.
