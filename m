From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-unwrapped: 106.0.5 -> 107.0
Date: Mon, 14 Nov 2022 18:14:40 +0000
Message-ID: <201201.rc1021904295@nixpkgs.nixlore.dev>
In-Reply-To: <201201.patch.22dafab65065@nixpkgs.nixlore.dev>
References: <201201@nixpkgs.nixlore.dev> <201201.patch.22dafab65065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201201#discussion_r1021904295
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
> @@ -3,10 +3,10 @@
> [...]
> +    version = "107.0";
>      src = fetchurl {
>        url = "mirror://mozilla/firefox/releases/${version}/source/firefox-${version}.source.tar.xz";
> -      sha512 = "879b054340d632c5d972888ceb67da0d02f28f6755e9683c8e4e7fb71b55bde0e588b98e24bae448ffea8ddd3e30c44dc0563554ecd69506862796a64ca040d7";
> +      sha512 = "4b442631079a13e1d11223499b1d8daf622d9d84b38898f9084670ddcb5738b73e0d967a5050d5930bf862aa69e8d46ebf6d751ac6d0f075a1d75ff4738bdb6e";
>      };
>  
>      # This patch could be applied anywhere (just rebuild, no effect)

does not apply anymore and needs to be removed for aarch64 to work
