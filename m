From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exiv2: 0.27.2 -> 0.27.3
Date: Tue, 01 Sep 2020 10:31:02 +0000
Message-ID: <96648.rc481039001@nixpkgs.nixlore.dev>
In-Reply-To: <96648.rc479834221@nixpkgs.nixlore.dev>
References: <96648@nixpkgs.nixlore.dev> <96648.rc479834221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96648#discussion_r481039001
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
> @@ -15,35 +15,35 @@
> [...]
>      # (setting it to an absolute path causes include files to go to $out/$out/include,
>      #  because the absolute path is interpreted with root at $out).
> +    # Can probably be removed once https://github.com/Exiv2/exiv2/pull/1263 is merged.
>      "-DCMAKE_INSTALL_INCLUDEDIR=include"
>      "-DCMAKE_INSTALL_LIBDIR=lib"
>    ];
>  
> +  patches = [

Yes, the conflict would need to be resolved. (And ideally also send pull request upstream against 0.27-maintenance branch.)
