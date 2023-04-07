From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotifywm: behave as patch with same binary name as spotify
Date: Fri, 07 Apr 2023 21:25:59 +0000
Message-ID: <222348.rc1160974991@nixpkgs.nixlore.dev>
In-Reply-To: <222348.patch.f3b780d933a6@nixpkgs.nixlore.dev>
References: <222348@nixpkgs.nixlore.dev> <222348.patch.f3b780d933a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222348#discussion_r1160974991
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotifywm/default.nix b/pkgs/applications/audio/spotifywm/default.nix
> @@ -10,22 +10,27 @@ stdenv.mkDerivation {
>      sha256 = "sha256-AsXqcoqUXUFxTG+G+31lm45gjP6qGohEnUSUtKypew0=";
>    };
>  
> -  buildInputs = [ xorg.libX11 ];
> +  buildInputs = [ xorg.libX11 makeWrapper ];

makeWrapper should be in nativeBuildInputs
