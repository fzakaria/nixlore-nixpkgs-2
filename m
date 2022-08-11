From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgx: init at 0.4.5
Date: Thu, 11 Aug 2022 02:20:01 +0000
Message-ID: <185767.rc943050060@nixpkgs.nixlore.dev>
In-Reply-To: <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
References: <185767@nixpkgs.nixlore.dev> <185767.patch.1d794cfd0689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185767#discussion_r943050060
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgx/default.nix b/pkgs/development/tools/rust/cargo-pgx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "0.4.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "tcdi";
> +    repo = "pgx";
> +    rev = "v${version}";
> +    sha256 = "sha256-M81n4ORhMYpXRonJxEgFMOuR0Deb5CN2df70ltviIqI=";
> +  };

Might be best to use `fetchCrate` here, since `cargo-pgx` is published as a separate crate.
