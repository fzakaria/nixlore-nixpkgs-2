From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aaaaxy: init at 1.3.372
Date: Thu, 16 Mar 2023 00:54:38 +0000
Message-ID: <220361.rc1137962809@nixpkgs.nixlore.dev>
In-Reply-To: <220361.rc1137538010@nixpkgs.nixlore.dev>
References: <220361@nixpkgs.nixlore.dev> <220361.rc1137538010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220361#discussion_r1137962809
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/aaaaxy/default.nix b/pkgs/games/aaaaxy/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  #nativeCheckInputs = [ xvfb-run ];
> +
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # Can't get GLX to work even though it seems to work in their CI system
> +    # If you know how to make this work, please submit a PR

I replaced the sentence you suggested to be removed with the main error message.
