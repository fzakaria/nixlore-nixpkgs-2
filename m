From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noisetorch: init at 0.5.1-beta
Date: Tue, 21 Jul 2020 07:42:26 +0000
Message-ID: <93480.rc457899931@nixpkgs.nixlore.dev>
In-Reply-To: <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
References: <93480@nixpkgs.nixlore.dev> <93480.patch.a28d5337b24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93480#discussion_r457899931
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/noisetorch/default.nix b/pkgs/applications/audio/noisetorch/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src =  fetchFromGitHub {
> +    owner = "lawl";
> +    repo  = "NoiseTorch";
> +    rev = version;
> +    sha256 = "1q0gfpqczlpybxcjjkiybcy6yc0gnrq8x27r0mpg4pvgwy7mps47";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];

This should now not be necessary anymore.
