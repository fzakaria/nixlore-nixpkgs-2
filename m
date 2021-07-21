From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] moonraker: init at unstable-2021-07-18, nixos/moonraker: init
Date: Wed, 21 Jul 2021 02:37:26 +0000
Message-ID: <130617.rc673618208@nixpkgs.nixlore.dev>
In-Reply-To: <130617.rc673176552@nixpkgs.nixlore.dev>
References: <130617@nixpkgs.nixlore.dev> <130617.rc673176552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130617#discussion_r673618208
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fluidd/default.nix b/pkgs/applications/misc/fluidd/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    unzip $src -d www
> +  '';
> +
> +  # We use a sub-directory to accomodate other types of files that might
> +  # be added in the future.
> +  installPhase = ''
> +    mkdir $out
> +    cp -r www $out/

Ok, moved it to `$out/share/fluidd/htdocs`.
