From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Systemd optional deps
Date: Sun, 02 Apr 2023 16:48:08 +0000
Message-ID: <217249.rc1155342862@nixpkgs.nixlore.dev>
In-Reply-To: <217249.rc1112701246@nixpkgs.nixlore.dev>
References: <217249@nixpkgs.nixlore.dev> <217249.rc1112701246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217249#discussion_r1155342862
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26702,14 +26704,17 @@ with pkgs;
>      withHomed = false;
>      withHwdb = false;
>      withImportd = false;
> +    withKmod = false;

(the kmod-builtin thing is only included if HAVE_KMOD is true https://github.com/systemd/systemd/blob/4f44d2c4f76922a4f48dd4473e6abaca40d7e555/src/udev/meson.build#L39 )
