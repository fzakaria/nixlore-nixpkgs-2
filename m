From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxifier: init at 0.13.0
Date: Sun, 10 Sep 2023 13:49:15 +0000
Message-ID: <254328.rc1320773938@nixpkgs.nixlore.dev>
In-Reply-To: <254328.rc1320756987@nixpkgs.nixlore.dev>
References: <254328@nixpkgs.nixlore.dev> <254328.rc1320756987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254328#discussion_r1320773938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tm/tmuxifier/package.nix b/pkgs/by-name/tm/tmuxifier/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    # Create directories.
> +    install -m 755 -d $out/bin/
> +    install -m 755 -d $out/share/init
> +
> +    # Perform installation.
> +    install -m 755 bin/tmuxifier $out/bin/
> +    install -m 644 init.fish init.sh init.tcsh $out/share/init
> +    cp -r lib libexec templates $out/share

Then we should patch tmuxifier to use the correct path.
