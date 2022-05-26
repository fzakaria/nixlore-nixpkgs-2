From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packwiz: init
Date: Thu, 26 May 2022 03:10:06 +0000
Message-ID: <174591.rc882277517@nixpkgs.nixlore.dev>
In-Reply-To: <174591.rc882274258@nixpkgs.nixlore.dev>
References: <174591@nixpkgs.nixlore.dev> <174591.rc882274258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174591#discussion_r882277517
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/packwiz/default.nix b/pkgs/tools/games/minecraft/packwiz/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +      --zsh <($out/bin/packwiz completion zsh)
> +  '';
> +
> +  meta = with lib; {
> +    description = "A command line tool for editing and distributing Minecraft modpacks, using a git-friendly TOML format";
> +    homepage = "https://packwiz.infra.link/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ infinidoge ];

Weird, it runs just fine with `nix run` from my testing. Isn't it supposed to grab from `pname`?
