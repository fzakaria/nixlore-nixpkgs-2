From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaresolverr: init at 2.2.6
Date: Sun, 11 Sep 2022 03:30:22 +0000
Message-ID: <190545.rc967749814@nixpkgs.nixlore.dev>
In-Reply-To: <190545.patch.9c091d31af7b@nixpkgs.nixlore.dev>
References: <190545@nixpkgs.nixlore.dev> <190545.patch.9c091d31af7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190545#discussion_r967749814
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/flaresolverr/default.nix b/pkgs/servers/flaresolverr/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "flaresolverr";
> +  version = "2.2.6";
> +
> +  src = fetchurl {
> +    url = "https://github.com/FlareSolverr/FlareSolverr/releases/download/v${version}/flaresolverr-v${version}-linux-x64.zip";

Is there a reason to use the prebuilt version? This excludes ARM and darwin.
