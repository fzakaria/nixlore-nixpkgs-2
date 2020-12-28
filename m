From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Mon, 28 Dec 2020 22:05:40 +0000
Message-ID: <107836.rc549501253@nixpkgs.nixlore.dev>
In-Reply-To: <107836.patch.e9fe70c13ed5@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.patch.e9fe70c13ed5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r549501253
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-native/default.nix b/pkgs/development/libraries/mapbox-gl-native/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rinigus";
> +    repo = "mapbox-gl-native";
> +    rev = "e18467d755f470b26f61f6893eddd76ecf0816e6";
> +    sha256 = "1x271gg9h81jpi70pv63i6lsa1zg6bzja9mbz7bsa4s02fpqy7wh";
> +    fetchSubmodules = true;
> +  };
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
