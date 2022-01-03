From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Mon, 03 Jan 2022 14:10:14 +0000
Message-ID: <153211.rc777498194@nixpkgs.nixlore.dev>
In-Reply-To: <153211.patch.d3f956aba324@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.patch.d3f956aba324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r777498194
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,46 @@
> +let

Are you sure this is the right place for evaluating NixOS? I'd have expected this to be in `nixos/default.nix` (but I know that place is already used). Maybe someone else has a good idea but this location makes it seem like importing that file gives me library functions around NixOS and not NixOS
