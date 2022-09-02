From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lots of cross fixes
Date: Fri, 02 Sep 2022 05:43:01 +0000
Message-ID: <189397.rc961306178@nixpkgs.nixlore.dev>
In-Reply-To: <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
References: <189397@nixpkgs.nixlore.dev> <189397.patch.da9a9a440415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189397#discussion_r961306178
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cogl/default.nix b/pkgs/development/libraries/cogl/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>    ] ++ lib.optional gstreamerSupport "--enable-cogl-gst"
>    ++ lib.optionals (!stdenv.isDarwin) [ "--enable-gles1" "--enable-gles2" ];
>  
> +  # TODO: this shouldn't propagate so many things
> +  # especially not gobject-introspection

cc @lovek323
