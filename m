From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sat, 27 Feb 2021 16:15:54 +0000
Message-ID: <114523.rc584151281@nixpkgs.nixlore.dev>
In-Reply-To: <114523.patch.594b21479632@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev> <114523.patch.594b21479632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#discussion_r584151281
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/poke/default.nix b/pkgs/applications/editors/poke/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +# Optional runtime libraries
> +# TODO: Enable guiSupport by default once it's more than just a stub
> +# TODO: Add nbdSupport, requires packaging libndb
> +, guiSupport ? false, tcl, tcllib, tk
> +, miSupport ? true, json_c
> +, textStylingSupport ? true
> +
> +# Test libraries

I think these comments are not useful. The code nicely explains the raison d'étre of these libraries.

It has the same effect of writing `i++; /*updates i by incrementing it*/`.
