From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Integration Test Driver: Improve documentation, Sync Docs with Code docstrings
Date: Sun, 09 Jul 2023 17:23:33 +0000
Message-ID: <242135.rc1257516451@nixpkgs.nixlore.dev>
In-Reply-To: <242135.rc1257467462@nixpkgs.nixlore.dev>
References: <242135@nixpkgs.nixlore.dev> <242135.rc1257467462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242135#discussion_r1257516451
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/machine-docstrings.nix b/nixos/lib/test-driver/machine-docstrings.nix
> @@ -0,0 +1,11 @@
> [...]
> +
> +let
> +  env = { nativeBuildInputs = [ python3 ]; };
> +in
> +
> +runCommand "machine-docstrings.md" env ''
> +  python3 ${./doc.py} ${./test_driver/machine.py} > $out
> +''

I incorporate all the things of this comment, but i don't understand how the renaming of things reduced the per derivation overhead - did i miss anything?
