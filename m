From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] portunus: init at 1.1.0-beta.2, nixos/portunus: init
Date: Wed, 27 Jul 2022 09:42:14 +0000
Message-ID: <182382.rc930850347@nixpkgs.nixlore.dev>
In-Reply-To: <182382.rc930487601@nixpkgs.nixlore.dev>
References: <182382@nixpkgs.nixlore.dev> <182382.rc930487601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182382#discussion_r930850347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/portunus/default.nix b/pkgs/servers/portunus/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildGoModule rec {
> +  pname = "portunus";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "majewsky";
> +    repo = "portunus";
> +    # rev = "v${version}";

Testing artifact, will go when we got 1.1.0 released.
