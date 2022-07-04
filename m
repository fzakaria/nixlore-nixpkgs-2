From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:33:25 +0000
Message-ID: <174634.rc913241184@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913241184
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -1,28 +1,26 @@
> [...]
>      owner = "ra3xdh";
>      repo = "qucs_s";
>      rev = version;
> -    sha256 = "0rrq2ddridc09m6fixdmbngn42xmv8cmdf6r8zzn2s98fqib5qd6";
> +    hash = "sha256-EvRL3L/vD+H/rRuwhzAm+EvH4vsn42J9js/3p+vmeP0=";
>    };
>  
>    nativeBuildInputs = [ wrapGAppsHook cmake ];

```suggestion
  nativeBuildInputs = [ cmake qttools wrapQtAppsHook ];
```
