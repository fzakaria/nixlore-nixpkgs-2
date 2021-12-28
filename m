From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo: init at 0.6
Date: Tue, 28 Dec 2021 05:27:21 +0000
Message-ID: <150981.rc775730693@nixpkgs.nixlore.dev>
In-Reply-To: <150981.rc775582496@nixpkgs.nixlore.dev>
References: <150981@nixpkgs.nixlore.dev> <150981.rc775582496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150981#discussion_r775730693
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/neo/default.nix b/pkgs/applications/misc/neo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "neo";
> +  version = "0.6";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/st3w/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";

Committed.
