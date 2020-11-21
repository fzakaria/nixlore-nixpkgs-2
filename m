From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add freeciv service
Date: Sat, 21 Nov 2020 14:45:18 +0000
Message-ID: <104460.rc528203893@nixpkgs.nixlore.dev>
In-Reply-To: <104460.patch.c4514aa554e8@nixpkgs.nixlore.dev>
References: <104460@nixpkgs.nixlore.dev> <104460.patch.c4514aa554e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104460#discussion_r528203893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/freeciv.nix b/nixos/modules/services/games/freeciv.nix
> @@ -0,0 +1,190 @@
> [...]
> +      description = "Freeciv Service";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      environment.HOME = "/var/lib/freeciv";
> +      serviceConfig = {
> +        Restart = "on-failure";
> +        RestartSec = "5s";
> +        #StandardInput = "fd:freeciv.socket";

Which of the sockets is correct?
