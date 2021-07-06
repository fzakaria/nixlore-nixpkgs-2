From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apksigcopier: init at 1.0.0
Date: Tue, 06 Jul 2021 00:18:51 +0000
Message-ID: <128921.rc664163699@nixpkgs.nixlore.dev>
In-Reply-To: <128921.rc663429873@nixpkgs.nixlore.dev>
References: <128921@nixpkgs.nixlore.dev> <128921.rc663429873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128921#discussion_r664163699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/apksigcopier/default.nix b/pkgs/development/tools/apksigcopier/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, python3Packages
> +, installShellFiles
> +, bash
> +, pandoc
> +}:
> +
> +# FIXME: how to "recommend" apksigner like the Debian package?
> +

We could also copy it into a separate output which gets cached by hydra.
