From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-json: add tests and make flags
Date: Sun, 04 Sep 2022 13:23:39 +0000
Message-ID: <189423.rc962313785@nixpkgs.nixlore.dev>
In-Reply-To: <189423.patch.2e375ea8ebe4@nixpkgs.nixlore.dev>
References: <189423@nixpkgs.nixlore.dev> <189423.patch.2e375ea8ebe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189423#discussion_r962313785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-json/default.nix b/pkgs/development/guile-modules/guile-json/default.nix
> @@ -15,19 +15,14 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      pkg-config texinfo
>    ];
>    buildInputs = [
>      guile
>    ];
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

I couldn't find why we want to set this or what this does.
