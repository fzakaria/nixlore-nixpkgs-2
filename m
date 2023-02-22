From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openloco: init at 23.02
Date: Wed, 22 Feb 2023 01:19:49 +0000
Message-ID: <217559.rc1113728919@nixpkgs.nixlore.dev>
In-Reply-To: <217559.patch.d6942e22f194@nixpkgs.nixlore.dev>
References: <217559@nixpkgs.nixlore.dev> <217559.patch.d6942e22f194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217559#discussion_r1113728919
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openloco/default.nix b/pkgs/games/openloco/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "An open source re-implementation of Chris Sawyer's Locomotion";
> +    homepage = "https://github.com/OpenLoco/OpenLoco";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ icewind1991 ];
> +  };

```suggestion
  meta = {
    description = "An open source re-implementation of Chris Sawyer's Locomotion";
    homepage = "https://github.com/OpenLoco/OpenLoco";
    license = lib.licenses.mit;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ icewind1991 ];
  };
```
