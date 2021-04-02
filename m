From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtension.disable-unredirect: init at unstable-2021-01-17
Date: Fri, 02 Apr 2021 14:59:53 +0000
Message-ID: <118310.rc606275344@nixpkgs.nixlore.dev>
In-Reply-To: <118310.patch.7216d19e4e2f@nixpkgs.nixlore.dev>
References: <118310@nixpkgs.nixlore.dev> <118310.patch.7216d19e4e2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118310#discussion_r606275344
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/disable-unredirect/default.nix b/pkgs/desktops/gnome-3/extensions/disable-unredirect/default.nix
> @@ -0,0 +1,31 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gnome-shell-extension-disable-unredirect";
> +  version = "2021-01-17";

```suggestion
  version = "unstable-2021-01-17";
```
