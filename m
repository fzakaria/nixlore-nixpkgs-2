From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] squashfs-tools-ng: 1.0.4 -> 1.1.0
Date: Thu, 01 Apr 2021 21:36:20 +0000
Message-ID: <118284.rc605959718@nixpkgs.nixlore.dev>
In-Reply-To: <118284.patch.725e4a0f6fcf@nixpkgs.nixlore.dev>
References: <118284@nixpkgs.nixlore.dev> <118284.patch.725e4a0f6fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118284#discussion_r605959718
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/squashfs-tools-ng/default.nix b/pkgs/tools/filesystems/squashfs-tools-ng/default.nix
> @@ -1,17 +1,17 @@
> [...]
>    src = fetchurl {
>      url = "https://infraroot.at/pub/squashfs/squashfs-tools-ng-${version}.tar.xz";
> -    sha256 = "04zvpws1nk3r2kr1k5in9di9fhn4zzciyndgnxnijmhiqpyrx072";
> +    sha256 = "1swsw5j8rrjxdxsfyd446f6g8f0k3mwg15baivi953i69c9981qi";
>    };
>  
> -  nativeBuildInputs = [ doxygen graphviz pkg-config perl ];
> +  nativeBuildInputs = [ doxygen graphviz pkgconfig perl ];

same here.
