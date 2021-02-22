From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 22 Feb 2021 20:26:27 +0000
Message-ID: <108354.rc580566545@nixpkgs.nixlore.dev>
In-Reply-To: <108354.rc579898822@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.rc579898822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r580566545
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  buildInputs = [
> +    zlib curl protobuf prime-server boost sqlite libspatialite lua geos
> +    python3 python3Packages.boost rapidjson zeromq
> +  ];
> +
> +  postUnpack = ''
> +    cp -vr ${osmbinary}/* source/third_party/OSM-binary/
> +    cp -vr ${date}/* source/third_party/date/

Symlinks seem to work. Updated.
