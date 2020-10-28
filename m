From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiowaveform: init at 1.4.2
Date: Wed, 28 Oct 2020 19:07:51 +0000
Message-ID: <101947.rc513694974@nixpkgs.nixlore.dev>
In-Reply-To: <101947.patch.0823dcedc3d7@nixpkgs.nixlore.dev>
References: <101947@nixpkgs.nixlore.dev> <101947.patch.0823dcedc3d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101947#discussion_r513694974
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/audiowaveform/default.nix b/pkgs/tools/audio/audiowaveform/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bbc";
> +    repo = "audiowaveform";
> +    rev = version;
> +    sha256 = "0k2s2f2hgq4pnjzfkgvjwgsflihmzdq7shicfjn0z2mzw4d1bvp2";
> +  };
> +
> +  buildInputs = [ cmake boost gd libsndfile libmad libid3tag ];

Move `cmake` to `nativeBuildInputs`.
