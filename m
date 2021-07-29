From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rott: init at 1.1.2
Date: Thu, 29 Jul 2021 08:09:01 +0000
Message-ID: <131864.rc678923869@nixpkgs.nixlore.dev>
In-Reply-To: <131864.patch.946ad968ffcb@nixpkgs.nixlore.dev>
References: <131864@nixpkgs.nixlore.dev> <131864.patch.946ad968ffcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131864#discussion_r678923869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rott/default.nix b/pkgs/games/rott/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    make SHAREWARE=${if buildShareware then "1" else "0"}
> +  '';
> +
> +  # Install the executable. In addition, we also create a wrapper script:
> +  # launch-rott that changes the current working directory to the data folder:
> +  # $HOME/.rott/data
> +  #
> +  # By default, the executable expects the game data to reside in the same

```suggestion
  # A wrapper is useful because by default the executable expects the game data to reside in the same
```
