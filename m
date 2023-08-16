From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.minichain: init at 0.3.3
Date: Wed, 16 Aug 2023 18:27:38 +0000
Message-ID: <248195.rc1296285137@nixpkgs.nixlore.dev>
In-Reply-To: <248195.rc1292279225@nixpkgs.nixlore.dev>
References: <248195@nixpkgs.nixlore.dev> <248195.rc1292279225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248195#discussion_r1296285137
X-GitHub-Login: samuela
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

Cool, didn't know that! I'll make a mental note that it can be added in a future PR
