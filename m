From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Fri, 10 Sep 2021 18:47:07 +0000
Message-ID: <119110.rc706398109@nixpkgs.nixlore.dev>
In-Reply-To: <119110.patch.8db3085561ad@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.patch.8db3085561ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r706398109
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/peertube/default.nix b/pkgs/servers/peertube/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +/*
> +updating:
> +cd pkgs/servers/peertube
> +git clone --depth 1 --branch v3.4.0 https://github.com/Chocobozzz/PeerTube.git /tmp/PeerTube
> +yarn2nix --lockfile=/tmp/PeerTube/yarn.lock > ./yarn/server.nix
> +yarn2nix --lockfile=/tmp/PeerTube/client/yarn.lock > ./yarn/client.nix
> +*/

the command for generating the tools.nix is missing.
