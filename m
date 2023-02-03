From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin(go-packages): init at 20.8
Date: Fri, 03 Feb 2023 07:48:03 +0000
Message-ID: <213522.rc1095446585@nixpkgs.nixlore.dev>
In-Reply-To: <213522.rc1094631788@nixpkgs.nixlore.dev>
References: <213522@nixpkgs.nixlore.dev> <213522.rc1094631788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213522#discussion_r1095446585
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/go-package/go-lib/default.nix b/pkgs/desktops/deepin/go-package/go-lib/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  # https://github.com/linuxdeepin/go-lib/pull/80
> +  patches = [ ./0001-fix-IsDir-for-symlink.patch ];
> +
> +  postPatch = replaceAll "/bin/sh" "${runtimeShell}";
> +
> +  propagatedBuildInputs = [

we can set this as dde-daemon/dde-api‘s buildInputs
