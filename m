From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Heroic Game Launcher repackaging
Date: Sat, 03 Sep 2022 22:53:06 +0000
Message-ID: <187960.rc962209866@nixpkgs.nixlore.dev>
In-Reply-To: <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
References: <187960@nixpkgs.nixlore.dev> <187960.patch.1abe038db935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187960#discussion_r962209866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
> @@ -0,0 +1,108 @@
> [...]
> +  extraInstallCommands = ''
> +    mkdir -p $out/share
> +    ln -s ${heroic-unwrapped}/share/applications $out/share
> +    ln -s ${heroic-unwrapped}/share/icons $out/share
> +  '';
> +
> +  meta = heroic-unwrapped.meta // {
> +    mainProgram = "heroic";

I think we should move this to heroic because it should already be not correct there.
