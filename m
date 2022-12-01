From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mesa: 0.8.7 -> 1.1.1
Date: Thu, 01 Dec 2022 08:49:33 +0000
Message-ID: <199113.rc1036837872@nixpkgs.nixlore.dev>
In-Reply-To: <199113.patch.89867128a7b5@nixpkgs.nixlore.dev>
References: <199113@nixpkgs.nixlore.dev> <199113.patch.89867128a7b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199113#discussion_r1036837872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mesa/default.nix b/pkgs/development/python-modules/mesa/default.nix
> @@ -13,9 +23,40 @@ buildPythonPackage rec {
> [...]
> +        url = "https://cdnjs.cloudflare.com/ajax/libs/d3/${d3_version}/d3.min.js";
> +        hash = "sha256-+MpQAOeqA18DtHk7JETZadE17KoMl0jCS89tlo6OWGM=";
> +      };
> +      chartjs_version = "3.6.1";
> +      chartjs = fetchurl {
> +        url = "https://cdn.jsdelivr.net/npm/chart.js@${chartjs_version}/dist/chart.min.js";
> +        hash = "sha256-bj8JMRF/ShthPyTNKaHVG4LwnGL/KNnJ5CAASgZE99I=";
> +      };

What nicer options do we have?
