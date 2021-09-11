From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-irc 0.26.1 -> 0.30.0
Date: Sat, 11 Sep 2021 16:28:28 +0000
Message-ID: <137035.rc706632476@nixpkgs.nixlore.dev>
In-Reply-To: <137035.patch.468e55e6fb77@nixpkgs.nixlore.dev>
References: <137035@nixpkgs.nixlore.dev> <137035.patch.468e55e6fb77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137035#discussion_r706632476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-irc/REVISION b/pkgs/servers/matrix-synapse/matrix-appservice-irc/REVISION
> @@ -0,0 +1 @@
> +0.30.0

Nix can return this value from the derivation eg ``nix-instantiate --eval -E 'with (import ./. { }).pkgs; python3Packages.pyopenssl.version'``
