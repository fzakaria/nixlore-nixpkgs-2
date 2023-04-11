From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {deepin/dde}-kwin: init
Date: Tue, 11 Apr 2023 09:36:29 +0000
Message-ID: <215075.rc1162555532@nixpkgs.nixlore.dev>
In-Reply-To: <215075.patch.952dceb87b2e@nixpkgs.nixlore.dev>
References: <215075@nixpkgs.nixlore.dev> <215075.patch.952dceb87b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215075#discussion_r1162555532
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-kwin/default.nix b/pkgs/desktops/deepin/core/dde-kwin/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +    sha256 = "sha256-qXN9AwjLnqO5BpnrX5PaSCKZ6ff874r08ubCMM272tA=";
> +  };
> +
> +  /*
> +    This is the final version of dde-kwin, upstream has been archived.
> +    We should remove this package when deepin-kwin release a new version.
> +    We need revert Dtk::Core target in postPatch,
> +    since the new dtkcore will break other deepin applications.

dde-kwin is not deepin-kwin，but cmake break some deepin applications，maybe it‘s not hard to solved
