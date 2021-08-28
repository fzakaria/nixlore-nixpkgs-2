From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipes-rs: init at 1.4.4
Date: Sat, 28 Aug 2021 22:35:41 +0000
Message-ID: <135615.rc697926011@nixpkgs.nixlore.dev>
In-Reply-To: <135615.patch.7a750b53e538@nixpkgs.nixlore.dev>
References: <135615@nixpkgs.nixlore.dev> <135615.patch.7a750b53e538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135615#discussion_r697926011
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/pipes-rs/default.nix b/pkgs/misc/screensavers/pipes-rs/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "lhvy";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "drqoKkju1EkcWGNnliEah37wVhtU2ddJSOZ5MnCNbuo=";
> +  };
> +
> +  cargoLock = { lockFile = ./Cargo.lock; };

What is the rationale behind providing the Cargo.lock file in nixpkgs and not from upstream?
