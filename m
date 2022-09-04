From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-git: add tests and make flags
Date: Sun, 04 Sep 2022 13:23:03 +0000
Message-ID: <189422.rc962313716@nixpkgs.nixlore.dev>
In-Reply-To: <189422.patch.5089b022b38e@nixpkgs.nixlore.dev>
References: <189422@nixpkgs.nixlore.dev> <189422.patch.5089b022b38e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189422#discussion_r962313716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-git/default.nix b/pkgs/development/guile-modules/guile-git/default.nix
> @@ -34,9 +29,16 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [
>      libgit2 scheme-bytestructures
>    ];
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

I couldn't find why we want to set this or what this does.

Also next time it would probably be easier to combine the 3 PRs.
