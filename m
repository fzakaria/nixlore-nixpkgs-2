From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 16:41:28 +0000
Message-ID: <124866.rc641958738@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641935788@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641935788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641958738
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,63 @@
> +{ nixpkgs, systems }:

flake-utils adds a lot of boilercode to work and needs to be included into almost every flake in the wild. Even the nix repo just invents a variants of it. This version is actually simpler since it directly returns `pkgs`.
