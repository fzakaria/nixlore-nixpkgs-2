From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Black Box terminal & Marble library
Date: Mon, 29 Aug 2022 13:55:47 +0000
Message-ID: <188609.rc957370768@nixpkgs.nixlore.dev>
In-Reply-To: <188609.rc957240810@nixpkgs.nixlore.dev>
References: <188609@nixpkgs.nixlore.dev> <188609.rc957240810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188609#discussion_r957370768
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +, qt5
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blackbox-terminal";
> +  version = "0.12.0";
> +
> +  strictDeps = false;

Yes, but the build breaks if it is enabled, which might be a future default.
