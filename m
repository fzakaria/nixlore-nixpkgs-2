From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins: normalize
Date: Mon, 05 Sep 2022 16:25:40 +0000
Message-ID: <189876.rc963041873@nixpkgs.nixlore.dev>
In-Reply-To: <189876.rc963036671@nixpkgs.nixlore.dev>
References: <189876@nixpkgs.nixlore.dev> <189876.rc963036671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189876#discussion_r963041873
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/default.nix b/pkgs/applications/video/obs-studio/plugins/default.nix
> @@ -1,18 +1,34 @@
>  { callPackage, libsForQt5, pkgsi686Linux }:
>  
> +# When adding new plugins:
> +# - Respect alphabetical order. On diversion, file a PR.
> +# - Feel free to *not* prefix packages with 'obs-'.

> - Plugin name should reflect upstream's name. Including or excluding `obs` prefix/suffix.

@06kellyjac  ?
