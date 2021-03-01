From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Osmscout server
Date: Mon, 01 Mar 2021 20:11:48 +0000
Message-ID: <108354.rc585017090@nixpkgs.nixlore.dev>
In-Reply-To: <108354.patch.4198e629872f@nixpkgs.nixlore.dev>
References: <108354@nixpkgs.nixlore.dev> <108354.patch.4198e629872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108354#discussion_r585017090
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmscout-server/default.nix b/pkgs/applications/misc/osmscout-server/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  # Replace the default valhalla.json with the valhalla 3.1 version
> +  postPatch = ''
> +    mv data/valhalla.json-3.1 data/valhalla.json
> +  '';
> +
> +  qmakeFlags = [ "SCOUT_FLAVOR=kirigami" ];

And possibly document this one too, although don't feel super strongly about it.
