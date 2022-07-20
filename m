From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] midi-trigger: init at 0.0.4
Date: Wed, 20 Jul 2022 21:12:16 +0000
Message-ID: <182015.rc926058587@nixpkgs.nixlore.dev>
In-Reply-To: <182015.rc925997449@nixpkgs.nixlore.dev>
References: <182015@nixpkgs.nixlore.dev> <182015.rc925997449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182015#discussion_r926058587
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-trigger/default.nix b/pkgs/applications/audio/midi-trigger/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "unclechu";
> +    repo = "MIDI-Trigger";
> +    rev = "v${version}";
> +    sha256 = "sha256-tMnN8mTd6Bm46ZIDy0JPSVe77xCZws2XwQLQexDWPgU=";
> +  };
> +
> +  nativeBuildInputs = [ gnumake pkg-config gcc ];

I pushed an override to Clang in `makeFlags` for Darwin platform.
