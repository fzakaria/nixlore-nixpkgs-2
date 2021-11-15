From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages from `nodePackages_latest` don't result in executables in $PATH.
Date: Mon, 15 Nov 2021 23:37:44 +0000
Message-ID: <145432.c969439694@nixpkgs.nixlore.dev>
In-Reply-To: <145432@nixpkgs.nixlore.dev>
References: <145432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145432#issuecomment-969439694
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node2nix only supports node_16 on master, the version included in nixpkgs does not support it.
Perhaps we could do a bump to unstable for node2nix ?
