From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Falkon: 3.1.0 -> 3.2.0
Date: Tue, 08 Feb 2022 01:54:59 +0000
Message-ID: <158472.rc801205008@nixpkgs.nixlore.dev>
In-Reply-To: <158472.patch.49ff7e72e48f@nixpkgs.nixlore.dev>
References: <158472@nixpkgs.nixlore.dev> <158472.patch.49ff7e72e48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158472#discussion_r801205008
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
> @@ -8,22 +8,22 @@
> [...]
> -  ];
> +  #patches = [
> +  #  # fixes build with qt5 5.14
> +  #  (fetchpatch {
> +  #    url = "https://github.com/KDE/falkon/commit/bbde5c6955c43bc744ed2c4024598495de908f2a.diff";
> +  #    sha256 = "0f7qcddvvdnij3di0acg7jwvwfwyd0xizlav4wccclbj8x7qp5ld";
> +  #  })
> +  #];

These need to go.
