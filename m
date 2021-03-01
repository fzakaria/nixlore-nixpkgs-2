From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 01 Mar 2021 20:11:16 +0000
Message-ID: <108354.rc585016794@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.4198e629872f@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.4198e629872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r585016794
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  nativeBuildInputs = [ qmake pkg-config qttools ];
> +  buildInputs = [
> +    kirigami2 qtquickcontrols2 qtlocation
> +    mapnik valhalla libosmscout osrm-backend libmicrohttpd_0_9_70
> +    libpostal sqlite marisa kyotocabinet boost protobuf date
> +  ];
> +
> +  # Replace the default valhalla.json with the valhalla 3.1 version

Can we explain here why we do this?
