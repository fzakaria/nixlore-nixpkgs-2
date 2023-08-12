From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.minichain: init at 0.3.3
Date: Sat, 12 Aug 2023 12:53:41 +0000
Message-ID: <248195.rc1292279225@nixpkgs.nixlore.dev>
In-Reply-To: <248195.patch.9d13a1dc9869@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev> <248195.patch.9d13a1dc9869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195#discussion_r1292279225
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minichain/default.nix b/pkgs/development/python-modules/minichain/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "jinja2-highlight"
> +    "trio"
> +
> +    # Not used anywhere:
> +    "eliot-tree"
> +
> +    # Not yet packaged in nixpkgs:
> +    "gradio"

FYI: gradio has recently been added to nixpkgs-staging in https://github.com/NixOS/nixpkgs/pull/241558.
I expect we'll be able to add it to the "optional" dependencies soon.
