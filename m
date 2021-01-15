From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Fri, 15 Jan 2021 21:10:46 +0000
Message-ID: <108562.rc558594399@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.68f2862b36cc@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.68f2862b36cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r558594399
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/octave-modules/parallel/default.nix b/pkgs/development/octave-modules/parallel/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchurl {
> +    url = "https://octave.sourceforge.io/download.php?package=${pname}-${version}.tar.gz";
> +    sha256 = "0wmpak01rsccrnb8is7fsjdlxw15157sqyf9s2fabr16yykfmvi8";
> +  };
> +
> +  buildInputs = [
> +    gnutls
> +    pkg-config

That should probably also be a nativeBuildInput.
