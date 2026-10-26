From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rill: init at 0.7.0
Date: Mon, 26 Oct 2026 21:48:49 +0000
Message-ID: <575637.rc4382907982@nixpkgs.nixlore.dev>
In-Reply-To: <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
References: <575637@nixpkgs.nixlore.dev> <575637.patch.45cc28010610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575637#discussion_r4382907982
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261026214849.DLr73DosrbkOosK9JJBo2Z_z_VX_mhEabmUZRRxRSJo@z>

> diff --git a/pkgs/by-name/ri/rill/package.nix b/pkgs/by-name/ri/rill/package.nix
> @@ -0,0 +1,68 @@
> +{
> +  stdenv,
> +  fetchFromCodeberg,
> +  lib,
> +
> +  # nativeBuildInputs

nit: remove redundant comments.
