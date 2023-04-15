From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose-language-service: init at 0.1.3
Date: Sat, 15 Apr 2023 16:04:06 +0000
Message-ID: <225844.c1509880415@nixpkgs.nixlore.dev>
In-Reply-To: <225844@nixpkgs.nixlore.dev>
References: <225844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225844#issuecomment-1509880415
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there is a way to do it, but Winter, one of the member of nixpkgs node team, said that `buildNpmPackage` is preferable to codegen with `node2nix`, so I use it.
see, https://github.com/NixOS/nixpkgs/pull/213590#issuecomment-1419018577
