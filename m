From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: init at 1.11.2
Date: Sun, 10 Jan 2021 19:59:11 +0000
Message-ID: <108093.rc554615149@nixpkgs.nixlore.dev>
In-Reply-To: <108093.rc550730671@nixpkgs.nixlore.dev>
References: <108093@nixpkgs.nixlore.dev> <108093.rc550730671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108093#discussion_r554615149
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sumneko-lua-language-server/default.nix b/pkgs/development/tools/sumneko-lua-language-server/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    cd 3rd/luamake
> +    ninja -f ninja/linux.ninja
> +    cd ../..
> +    ./3rd/luamake/luamake rebuild
> +  '';

Is this not already done? https://github.com/mjlbach/nixpkgs/blob/a57ba9ea13c2f09a467e9237c516ba22a09ae93f/pkgs/development/tools/build-managers/ninja/setup-hook.sh#L6-L13
