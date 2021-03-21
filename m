From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] GNOME 40 fixups
Date: Sun, 21 Mar 2021 12:58:09 +0000
Message-ID: <117115.rc598275889@nixpkgs.nixlore.dev>
In-Reply-To: <117115.patch.0f6e413b09a5@nixpkgs.nixlore.dev>
References: <117115@nixpkgs.nixlore.dev> <117115.patch.0f6e413b09a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117115#discussion_r598275889
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libsigcxx/default.nix b/pkgs/development/libraries/libsigcxx/default.nix
> @@ -1,15 +1,15 @@
> [...]
>    src = fetchurl {
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "00v08km4wwzbh6vjxb21388wb9dm6g2xh14rgwabnv4c2wk5z8n9";
> +    sha256 = "sha256-3aF23EaBvanVoqwbxVJzvdOBZit6bUnpGCZ9E+h3Ths=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config gnum4 ];
> +  nativeBuildInputs = [ pkg-config meson ninja gnum4 ];

Is gnum4 still needed with meson? Maybe add comment.
