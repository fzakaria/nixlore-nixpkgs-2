From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Mon, 24 Jul 2023 23:05:13 +0000
Message-ID: <238378.rc1272840721@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1272415897@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1272415897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1272840721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/omorfi/default.nix b/pkgs/development/libraries/omorfi/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +, hfst
> +, hfst-ospell
> +, icu
> +, libvoikko
> +, makeWrapper
> +, pkg-config
> +, python3
> +, python3Packages

If overlays are done incorrect, those could point to different python versions, so we generally try to use python*.pkgs instead of python*Packages when it is already available.
