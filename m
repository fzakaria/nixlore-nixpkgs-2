From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud-tts: mark as broken
Date: Fri, 13 May 2022 22:26:28 +0000
Message-ID: <172899.rc872873955@nixpkgs.nixlore.dev>
In-Reply-To: <172899.patch.2b36595596e3@nixpkgs.nixlore.dev>
References: <172899@nixpkgs.nixlore.dev> <172899.patch.2b36595596e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172899#discussion_r872873955
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blightmud/default.nix b/pkgs/games/blightmud/default.nix
> @@ -75,5 +75,6 @@ rustPlatform.buildRustPackage rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ cpu ];
>      platforms = platforms.linux;
> +    broken = withTTS;

The error should be commented above
