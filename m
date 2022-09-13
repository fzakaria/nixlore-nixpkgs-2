From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-sdk-crypto-nodejs: init at 0.1.0-beta.2
Date: Tue, 13 Sep 2022 23:07:35 +0000
Message-ID: <191129.rc970153116@nixpkgs.nixlore.dev>
In-Reply-To: <191129.patch.cb6c372c1b41@nixpkgs.nixlore.dev>
References: <191129@nixpkgs.nixlore.dev> <191129.patch.cb6c372c1b41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191129#discussion_r970153116
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix b/pkgs/development/libraries/matrix-sdk-crypto-nodejs/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "matrix-org";
> +    repo = "matrix-rust-sdk";
> +    rev = "${pname}-v${version}";
> +    hash = "sha256-t9iaIfiw8m86Z0AvXgDaNVuy8odGSOf3gU/UtR6bevk=";
> +  };
> +
> +  patches = [ ./cargo-lock.patch ];

This can be removed next update, as a `Cargo.lock` has been added since this release.
