From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra6: 6-0-785-0 -> 6-0-794-0
Date: Wed, 23 Aug 2023 13:29:47 +0000
Message-ID: <250600.rc1303024663@nixpkgs.nixlore.dev>
In-Reply-To: <250600.rc1301133521@nixpkgs.nixlore.dev>
References: <250600@nixpkgs.nixlore.dev> <250600.rc1301133521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250600#discussion_r1303024663
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra6.nix b/pkgs/applications/science/math/geogebra/geogebra6.nix
> @@ -32,7 +32,7 @@ let
>          "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
>          "https://web.archive.org/web/20230627211859/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"

> Hmm, interesting. I thought the reason for this being broken on stable was the removal of the older version but I suppose it should have worked?

Sure, "removal of the older version" == "keeps only 4 last releases".
