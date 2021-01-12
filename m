From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3, i3-gaps: 4.18.3 -> 4.19
Date: Tue, 12 Jan 2021 14:52:20 +0000
Message-ID: <109106.rc555830283@nixpkgs.nixlore.dev>
In-Reply-To: <109106.patch.af56bbf6ac97@nixpkgs.nixlore.dev>
References: <109106@nixpkgs.nixlore.dev> <109106.patch.af56bbf6ac97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109106#discussion_r555830283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/default.nix b/pkgs/applications/window-managers/i3/default.nix
> @@ -1,18 +1,18 @@
> [...]
> -    url = "https://i3wm.org/downloads/${pname}-${version}.tar.bz2";
> -    sha256 = "03dijnwv2n8ak9jq59fhq0rc80m5wjc9d54fslqaivnnz81pkbjk";
> +    url = "https://i3wm.org/downloads/${pname}-${version}.tar.xz";
> +    sha256 = "0wjq6lkidg0g474xsln1fhbxci7zclq3748sda10f1n7q01qp95c";
>    };
>  
> -  nativeBuildInputs = [ which pkgconfig makeWrapper installShellFiles ];
> +  nativeBuildInputs = [ which pkgconfig makeWrapper meson ninja installShellFiles ];

Do we still require which and pkg-config?

If so please change pkgconfig to pkg-config.
