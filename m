From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbonsai: init at 1.0.0
Date: Thu, 04 Mar 2021 11:56:19 +0000
Message-ID: <115062.rc587408946@nixpkgs.nixlore.dev>
In-Reply-To: <115062.r604019581@nixpkgs.nixlore.dev>
References: <115062@nixpkgs.nixlore.dev> <115062.r604019581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115062#discussion_r587408946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/bat.nix b/nixos/tests/bat.nix
> @@ -1,4 +1,5 @@
> -import ./make-test-python.nix ({ pkgs, ... }: {
> +import ./make-test-python.nix ({ pkgs, ... }:

Can you revert this unrelated change?
