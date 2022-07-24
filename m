From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ithc: init at unstable-2022-06-07
Date: Sun, 24 Jul 2022 15:09:21 +0000
Message-ID: <181330.rc928272414@nixpkgs.nixlore.dev>
In-Reply-To: <181330.rc928165151@nixpkgs.nixlore.dev>
References: <181330@nixpkgs.nixlore.dev> <181330.rc928165151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181330#discussion_r928272414
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ithc/default.nix b/pkgs/os-specific/linux/ithc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "ithc-linux";
> +    rev = "5af2a2213d2f3d944b19ec7ccdb96f16d56adddb";
> +    hash = "sha256-p4TooWUOWPfNdePE18ESmRJezPDAl9nLb55LQtkJiSg=";
> +  };
> +
> +  setSourceRoot = ''
> +    export sourceRoot=$(pwd)/source/src
> +  '';

Doesn't look that wrong to me. Did you try rebuilding on your system if it works?
