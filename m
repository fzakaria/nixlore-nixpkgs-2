From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Thu, 26 Oct 2023 14:34:36 +0000
Message-ID: <257400.rc1373283647@nixpkgs.nixlore.dev>
In-Reply-To: <257400.rc1372955424@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev> <257400.rc1372955424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#discussion_r1373283647
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-application-manager/default.nix b/pkgs/desktops/deepin/core/dde-application-manager/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linuxdeepin";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-1P265xqlL/wML66nKdfTgkRx6MCpLwrt5rXu+CyeShU=";
> +  };
> +
> +  # remove this patch after next release

dde-application-manager use `develop/refact` branch. The new application-manager does not have a hard coded path, but the interface has changed and needs to wait for other dde components to adapt
