From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exifprobe: init at unstable-2018-06-19
Date: Tue, 27 Oct 2020 09:09:48 +0000
Message-ID: <101822.rc512522581@nixpkgs.nixlore.dev>
In-Reply-To: <101822.patch.35f812848eb9@nixpkgs.nixlore.dev>
References: <101822@nixpkgs.nixlore.dev> <101822.patch.35f812848eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101822#discussion_r512522581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/exifprobe/default.nix b/pkgs/tools/graphics/exifprobe/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mv $out/usr/share $out/share
> +    rm -r $out/usr
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Tool for reading EXIF data from image files produced by digital cameras";
> +    homepage = "https://github.com/hfiguiere/exifprobe";
> +    maintainers = with maintainers; [ siraben ];

You missed the license. It looks like a modified BSD License but I am unsure.
