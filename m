From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Fri, 10 Sep 2021 18:56:38 +0000
Message-ID: <119110.rc706403432@nixpkgs.nixlore.dev>
In-Reply-To: <119110.rc706398109@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev> <119110.rc706398109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#discussion_r706403432
X-GitHub-Login: Izorkin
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

Fixed.
