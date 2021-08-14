From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pytwitchapi: init at 2.3.2
Date: Sat, 14 Aug 2021 20:55:29 +0000
Message-ID: <133871.rc688990970@nixpkgs.nixlore.dev>
In-Reply-To: <133871.rc688947968@nixpkgs.nixlore.dev>
References: <133871@nixpkgs.nixlore.dev> <133871.rc688947968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133871#discussion_r688990970
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyTwitchAPI/default.nix b/pkgs/development/python-modules/pyTwitchAPI/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  propagatedBuildInputs = [
> +    aiohttp
> +    python-dateutil
> +    requests
> +    websockets
> +  ];
> +
> +  doChecks = false;

Changes implemented
