From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Mon, 18 Jan 2021 13:11:29 +0000
Message-ID: <93436.rc559556842@nixpkgs.nixlore.dev>
In-Reply-To: <93436.patch.a298b28f00c8@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.patch.a298b28f00c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r559556842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/builder.sh b/pkgs/applications/science/electronics/vivado/builder.sh
> @@ -0,0 +1,70 @@
> +source $stdenv/setup

Please move this into the nix file in the correct phases.
