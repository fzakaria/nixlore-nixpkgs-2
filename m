From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepwave: init at 0.0.11
Date: Mon, 20 Jun 2022 17:25:25 +0000
Message-ID: <178145.rc901880293@nixpkgs.nixlore.dev>
In-Reply-To: <178145.rc901870631@nixpkgs.nixlore.dev>
References: <178145@nixpkgs.nixlore.dev> <178145.rc901870631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178145#discussion_r901880293
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deepwave/default.nix b/pkgs/development/python-modules/deepwave/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  preBuild = ''
> +    export HOME=$(mktemp -d)
> +  '';
> +
> +  propagatedBuildInputs = [ pytorch ];
> +
> +  checkInputs = [
> +    ninja

Could you add some explanation about that to the derivation? Then others will think about it instead of maybe moving it anyway in a treewide PR or whatever.
