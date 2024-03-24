From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] anylogic-ple: init at 8.8.6
Date: Sun, 24 Mar 2024 07:46:37 +0000
Message-ID: <224169.rc1536760089@nixpkgs.nixlore.dev>
In-Reply-To: <224169.rc1163838026@nixpkgs.nixlore.dev>
References: <224169@nixpkgs.nixlore.dev> <224169.rc1163838026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224169#discussion_r1536760089
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/anylogic/default.nix b/pkgs/applications/science/logic/anylogic/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +      mv anylogic $out/opt
> +      mkdir -p $out/share/icons
> +      ln -s $out/opt/anylogic/icon.xpm $out/share/icons/anylogic-ple.xpm
> +
> +      mkdir -p $out/bin
> +      cat > $out/bin/anylogic <<EOF
> +      #! $SHELL -e
> +      exec ${steam-run}/bin/steam-run $out/opt/anylogic/anylogic

I don't know
