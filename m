From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: init at 2023-01-05
Date: Thu, 02 Feb 2023 14:37:42 +0000
Message-ID: <212801.rc1094615120@nixpkgs.nixlore.dev>
In-Reply-To: <212801.patch.cd59cd029950@nixpkgs.nixlore.dev>
References: <212801@nixpkgs.nixlore.dev> <212801.patch.cd59cd029950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212801#discussion_r1094615120
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    #!${stdenv.shell}
> +    exec ${rlwrap}/bin/rlwrap ${jdk}/bin/java -classpath "$out/lib/frink.jar" frink.gui.FrinkStarter "\$@"
> +    EOF
> +
> +    chmod a+x "$out/bin/frink"
> +
> +    runHook postInstall
> +  '';

```suggestion
  '';

```
