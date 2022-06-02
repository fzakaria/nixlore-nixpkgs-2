From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: 1.29.2 -> 2.6.0
Date: Thu, 02 Jun 2022 08:46:18 +0000
Message-ID: <175843.c1144610035@nixpkgs.nixlore.dev>
In-Reply-To: <175843@nixpkgs.nixlore.dev>
References: <175843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175843#issuecomment-1144610035
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`v2` is packaged as `docker-compose_2`, might be able to drop the `v1` derivation and rename the top-level attr?
https://github.com/NixOS/nixpkgs/blob/cbd66894e60294c14b20b34b4a00950cb224a897/pkgs/applications/virtualization/docker/compose.nix#L4-L5
https://github.com/NixOS/nixpkgs/blob/cbd66894e60294c14b20b34b4a00950cb224a897/pkgs/applications/virtualization/docker/default.nix#L139
