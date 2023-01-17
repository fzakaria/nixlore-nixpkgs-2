From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z & nixos/programs.z: init at 1622481819
Date: Tue, 17 Jan 2023 15:36:14 +0000
Message-ID: <143756.rc1072364618@nixpkgs.nixlore.dev>
In-Reply-To: <143756.rc739877067@nixpkgs.nixlore.dev>
References: <143756@nixpkgs.nixlore.dev> <143756.rc739877067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143756#discussion_r1072364618
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z/default.nix b/pkgs/tools/misc/z/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +          { owner = "rupa";
> +            repo = "z";
> +            rev = "b82ac78a2d4457d2ca09973332638f123f065fd1";
> +            sha256 = "0phk9lswwxsypchb11qsnxy1pv5xg1zkrqj8im6x2icma63hfcz2";
> +          };
> +
> +      phases = [ "unpackPhase" "installPhase" ];
> +

What am I supposed to do instead, disable all the phases I don't want with the relevant attributes?
