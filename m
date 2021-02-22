From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Mon, 22 Feb 2021 18:56:42 +0000
Message-ID: <113716.c783596697@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-783596697
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `configFile.path`  is passed with `-c` [here](https://github.com/NixOS/nixpkgs/blob/d4189f68fdbe0b14b7637447cb0efde2711f4abf/nixos/modules/services/networking/supplicant.nix#L29). `extraConf` is written to a file and passed with `-I`.
