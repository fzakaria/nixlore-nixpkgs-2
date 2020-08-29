From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k2pdfopt: 2.51a -> 2.53
Date: Sat, 29 Aug 2020 02:42:38 +0000
Message-ID: <93631.rc479597311@nixpkgs.nixlore.dev>
In-Reply-To: <93631.rc479509207@nixpkgs.nixlore.dev>
References: <93631@nixpkgs.nixlore.dev> <93631.rc479509207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93631#discussion_r479597311
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k2pdfopt/default.nix b/pkgs/applications/misc/k2pdfopt/default.nix
> @@ -11,44 +11,119 @@
> [...]
> +# of creating and applying these patches in this way is that minor updates
> +# (esp. security fixes) might still allow these patches to apply successfully.
> +#
> +# The current approach creates these patches using nix. This has the benefit of
> +# easier review and should hopefully be simpler to update in the future.
> +
> +let
> +  # Create a patch against src based on changes applied in patchCommands

Yeah, it does seem pretty generic. I wonder if there are other places in nixpkgs that could use something like this.
