From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitch: init at 0.1.6
Date: Wed, 21 Sep 2022 04:50:29 +0000
Message-ID: <192145.rc976031917@nixpkgs.nixlore.dev>
In-Reply-To: <192145.patch.f80f96218c7a@nixpkgs.nixlore.dev>
References: <192145@nixpkgs.nixlore.dev> <192145.patch.f80f96218c7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192145#discussion_r976031917
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nitch/default.nix b/pkgs/tools/misc/nitch/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +nimPackages.buildNimPackage rec {
> +  pname = "nitch";
> +  version = "0.1.6";
> +  nimBinOnly = true;
> +  src = fetchFromGitHub {
> +    owner = "quasigod-io";
> +    repo = "nitch";
> +    rev = "42ad6899931dd5e0cec7b021c2b7e383fcc891f3";

I see you're the maintainer. Would you like to tag the release, so it can be referred here by the tag name instead of a bare hash? It makes future updates simpler.
