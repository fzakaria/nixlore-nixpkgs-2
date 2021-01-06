From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtype: 2020-09-14 -> 0.3
Date: Wed, 06 Jan 2021 15:43:24 +0000
Message-ID: <108515.rc552728236@nixpkgs.nixlore.dev>
In-Reply-To: <108515.rc552597043@nixpkgs.nixlore.dev>
References: <108515@nixpkgs.nixlore.dev> <108515.rc552597043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108515#discussion_r552728236
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wtype/default.nix b/pkgs/tools/wayland/wtype/default.nix
> @@ -10,18 +11,18 @@
> [...]
> -    rev = "74071228dea4047157ae82960a2541ecc431e4a1";
> -    sha256 = "1ncspxpnbwv1vkfmxs58q7aykjb6skaa1pg5sw5h798pss5j80rd";
> +    rev = "v${version}";
> +    hash = "sha256-8q2PxI3ItR4tsP/KOiSlqnuK4ZSe7OdekheolEFVmys=";
>    };
>  
> -  nativeBuildInputs = [ meson ninja pkg-config wayland ];
> +  nativeBuildInputs = [ meson ninja pkg-config wayland git ];

I didn't realize it was an optional dependency. I vaguely recall nix-build failed without it, but after removing nix-build is still happy and the app works (for my limited test of just a couple of keystrokes).

I've updated the merge request accordingly.
