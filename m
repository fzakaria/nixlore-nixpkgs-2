From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nusmv: init at 2.6.0
Date: Sun, 09 Oct 2022 21:47:43 +0000
Message-ID: <195226.rc990844490@nixpkgs.nixlore.dev>
In-Reply-To: <195226.patch.9310061a5bfb@nixpkgs.nixlore.dev>
References: <195226@nixpkgs.nixlore.dev> <195226.patch.9310061a5bfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195226#discussion_r990844490
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/nusmv/default.nix b/pkgs/applications/science/logic/nusmv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "NuSMV";
> +  version = "2.6.0";
> +
> +  src = fetchurl {
> +    url = "https://nusmv.fbk.eu/distrib/NuSMV-${version}-linux64.tar.gz";

There is no source available?
Or the source is much hard to compile?
