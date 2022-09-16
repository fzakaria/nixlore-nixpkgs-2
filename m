From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.visualization-waveform: init at 19.0.2
Date: Fri, 16 Sep 2022 16:20:04 +0000
Message-ID: <190987.rc973191187@nixpkgs.nixlore.dev>
In-Reply-To: <190987.patch.3588521718c3@nixpkgs.nixlore.dev>
References: <190987@nixpkgs.nixlore.dev> <190987.patch.3588521718c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190987#discussion_r973191187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/addons/visualization-waveform/default.nix b/pkgs/applications/video/kodi/addons/visualization-waveform/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "xbmc";
> +    repo = namespace;
> +    rev = "${version}-${rel}";
> +    hash = "sha256-IQLW4CDNtt/ptE679hnoXbharq61Ru9S2m7QbJLtNSI=";
> +  };
> +
> +  extraBuildInputs = [ pkgconfig libGL ];

```suggestion
  extraBuildInputs = [ pkg-config libGL ];
```
