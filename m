From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alps: init at 2021-09-29
Date: Sun, 05 Dec 2021 07:20:49 +0000
Message-ID: <148674.rc762521345@nixpkgs.nixlore.dev>
In-Reply-To: <148674.patch.6f05ed537192@nixpkgs.nixlore.dev>
References: <148674@nixpkgs.nixlore.dev> <148674.patch.6f05ed537192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148674#discussion_r762521345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alps/default.nix b/pkgs/servers/alps/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "alps";
> +  version = "d4c35f3c3157bece8e50fd95f2ee1081be30d7ae";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~migadu";
> +    repo = "alps";
> +    rev = "v${version}";
> +    sha256 = "0000000000000000000000000000000000000000000000000000";

You are missing a top-level entry and you can run nix-build locally to get this.
