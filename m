From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-web: convert to buildNpmPackage
Date: Thu, 10 Nov 2022 15:06:45 +0000
Message-ID: <200475.c1310431434@nixpkgs.nixlore.dev>
In-Reply-To: <200475@nixpkgs.nixlore.dev>
References: <200475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200475#issuecomment-1310431434
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't the package set for jellyfin self-contained in its own [`node-deps.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/jellyfin/node-deps.nix)? Or are there some dependencies pulled from the global `node-packages.nix` as well? I'm not very familiar with the Node ecosystem of nixpkgs.
