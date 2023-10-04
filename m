From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Wed, 04 Oct 2023 13:53:29 +0000
Message-ID: <250633.rc1345837850@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1344316489@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1344316489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1345837850
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/base.nix b/pkgs/applications/science/electronics/horizon-eda/base.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pkgs.libarchive
> +    pkgs.libepoxy
> +    pkgs.libgit2
> +    pkgs.librsvg
> +    pkgs.libuuid
> +    pkgs.opencascade-occt
> +    pkgs.podofo
> +    pkgs.sqlite

see the new suggestion i added. Maybe `pkgs` is the wrong source
