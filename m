From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Thu, 13 Apr 2023 00:37:13 +0000
Message-ID: <225322.rc1164804532@nixpkgs.nixlore.dev>
In-Reply-To: <225322.patch.b44a299381f3@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev> <225322.patch.b44a299381f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#discussion_r1164804532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -0,0 +1,224 @@
> [...]
> +# Extra preferences
> +, extraPrefs ? ""
> +}:
> +
> +let
> +  libPath = lib.makeLibraryPath libPkgs;
> +
> +  libPkgs = [

We don't need this on an extra variable
