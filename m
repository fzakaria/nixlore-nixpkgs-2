From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init
Date: Tue, 17 May 2022 22:28:05 +0000
Message-ID: <167060.rc875313813@nixpkgs.nixlore.dev>
In-Reply-To: <167060.patch.9eacbef56d79@nixpkgs.nixlore.dev>
References: <167060@nixpkgs.nixlore.dev> <167060.patch.9eacbef56d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167060#discussion_r875313813
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/godns.nix b/nixos/tests/godns.nix
> @@ -0,0 +1,16 @@
> [...]
> +
> +{
> +  name = "godns";
> +  meta.maintainers = with maintainers; [ tboerger ];
> +
> +  nodes.machine =
> +    { pkgs, ... }:
> +    { services.godns.enable = true; };

A more comprehensive test would be nice
