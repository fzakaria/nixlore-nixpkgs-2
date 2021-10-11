From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 11 Oct 2021 12:59:06 +0000
Message-ID: <119110.rc726095192@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.8db3085561ad@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.8db3085561ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r726095192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +/*
> +updating:
> +cd pkgs/servers/peertube
> +git clone --depth 1 --branch v3.4.0 https://github.com/Chocobozzz/PeerTube.git /tmp/PeerTube
> +yarn2nix --lockfile=/tmp/PeerTube/yarn.lock > ./yarn/server.nix
> +yarn2nix --lockfile=/tmp/PeerTube/server/tools/yarn.lock > ./yarn/tools.nix
> +yarn2nix --lockfile=/tmp/PeerTube/client/yarn.lock > ./yarn/client.nix

Why not put that into an update script?
