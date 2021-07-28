From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] support installation of luarocks packages as vim plugins
Date: Wed, 28 Jul 2021 12:46:53 +0000
Message-ID: <131499.rc678266743@nixpkgs.nixlore.dev>
In-Reply-To: <131499@nixpkgs.nixlore.dev>
References: <131499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131499#discussion_r678266743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-install-hook.sh b/pkgs/misc/vim-plugins/vim-install-hook.sh
> @@ -0,0 +1,37 @@
> [...]
> +        fi
> +
> +        if [ -n "$addonInfo" ]; then
> +          echo "$addonInfo" > $target/addon-info.json
> +        fi
> +    runHook postInstall
> +    echo "Finished executing vimPluginInstallPhase"
> +}

This is formated inconsistend.
