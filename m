From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 11.1.5 -> 11.2.0
Date: Mon, 23 Nov 2020 20:06:46 +0000
Message-ID: <103466.rc528965519@nixpkgs.nixlore.dev>
In-Reply-To: <103466.patch.44e2d0d402f7@nixpkgs.nixlore.dev>
References: <103466@nixpkgs.nixlore.dev> <103466.patch.44e2d0d402f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103466#discussion_r528965519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -23,11 +23,6 @@ stdenv.mkDerivation rec {
>    buildInputs = [ fuse glib icu libdnet libmspack libtirpc openssl pam procps rpcsvc-proto xercesc ]
>        ++ lib.optionals withX [ gdk-pixbuf-xlib gtk3 gtkmm3 libX11 libXext libXinerama libXi libXrender libXrandr libXtst ];
>  
> -  patches = [
> -    ./recognize_nixos.patch

This patch can't be dropped as it isn't upstreamed yet.
