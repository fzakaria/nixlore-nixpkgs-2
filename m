From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hex-a-hop: init at 1.1.0
Date: Sat, 15 Apr 2023 09:42:50 +0000
Message-ID: <224248.rc1167465768@nixpkgs.nixlore.dev>
In-Reply-To: <224248.rc1162666271@nixpkgs.nixlore.dev>
References: <224248@nixpkgs.nixlore.dev> <224248.rc1162666271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224248#discussion_r1167465768
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hex-a-hop/default.nix b/pkgs/games/hex-a-hop/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    exec = pname;
> +    icon = pname;
> +    desktopName = pname;
> +    comment = meta.description;
> +    type = "Application";
> +    categories = [ "Game" "LogicGame" ];
> +    startupNotify = false;
> +  };

Ah, it used to live under the debian directory apparently. Install from there then.
