From: "edbentley" <edbentley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiowaveform: init at 1.4.2
Date: Thu, 29 Oct 2020 12:34:11 +0000
Message-ID: <101947.rc514222982@nixpkgs.nixlore.dev>
In-Reply-To: <101947.rc513703567@nixpkgs.nixlore.dev>
References: <101947@nixpkgs.nixlore.dev> <101947.rc513703567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101947#discussion_r514222982
X-GitHub-Login: edbentley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/audiowaveform/default.nix b/pkgs/tools/audio/audiowaveform/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    repo = "audiowaveform";
> +    rev = version;
> +    sha256 = "0k2s2f2hgq4pnjzfkgvjwgsflihmzdq7shicfjn0z2mzw4d1bvp2";
> +  };
> +
> +  buildInputs = [ cmake boost gd libsndfile libmad libid3tag ];
> +
> +  cmakeFlags = [ "-DENABLE_TESTS=0" ];

Oh nice, added 👍
