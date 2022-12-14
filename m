From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] booster: init at 0.9
Date: Wed, 14 Dec 2022 20:51:16 +0000
Message-ID: <203017.rc1048960650@nixpkgs.nixlore.dev>
In-Reply-To: <203017.patch.468460793593@nixpkgs.nixlore.dev>
References: <203017@nixpkgs.nixlore.dev> <203017.patch.468460793593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203017#discussion_r1048960650
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/booster/default.nix b/pkgs/applications/system/booster/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  # integration tests are run against the current kernel
> +  doCheck = false;
> +
> +  buildInputs = [ kbd lz4 xz ];
> +
> +  nativeBuildInputs = [ makeWrapper ] ++ buildInputs;

Why do we need them in nativeBuildInputs?
