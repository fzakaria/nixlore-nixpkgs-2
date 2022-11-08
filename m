From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: init at 0.6.6
Date: Tue, 08 Nov 2022 03:11:47 +0000
Message-ID: <177024.rc1016102248@nixpkgs.nixlore.dev>
In-Reply-To: <177024.patch.bcd08d6dc188@nixpkgs.nixlore.dev>
References: <177024@nixpkgs.nixlore.dev> <177024.patch.bcd08d6dc188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177024#discussion_r1016102248
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sheldon/default.nix b/pkgs/tools/misc/sheldon/default.nix
> @@ -0,0 +1,60 @@
> +{ lib
> +, stdenv
> +, fetchCrate
> +, rustPlatform
> +, pkg-config
> +, openssl
> +, installShellFiles
> +, Security

`error: Function called without required argument "Security" at ...`

fix in https://github.com/NixOS/nixpkgs/pull/200123
