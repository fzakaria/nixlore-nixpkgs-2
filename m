From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpich: fix darwin build
Date: Fri, 07 May 2021 04:22:21 +0000
Message-ID: <121983.c834053309@nixpkgs.nixlore.dev>
In-Reply-To: <121983@nixpkgs.nixlore.dev>
References: <121983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121983#issuecomment-834053309
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not modify the Linux build at all. The cached version of mpich is used. I tested using the `nixos/nix` docker image.
