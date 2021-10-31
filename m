From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildichat-web, schildichat-desktop: init at 1.9.0-sc.1
Date: Sun, 31 Oct 2021 13:43:27 +0000
Message-ID: <142662.rc739813151@nixpkgs.nixlore.dev>
In-Reply-To: <142662.rc738706217@nixpkgs.nixlore.dev>
References: <142662@nixpkgs.nixlore.dev> <142662.rc738706217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142662#discussion_r739813151
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix
> @@ -0,0 +1,128 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    pushd element-desktop
> +    npx tsc
> +    yarn run i18n

Are you sure? Would this be translated without the overlays?

![image](https://user-images.githubusercontent.com/86169957/139586546-0fe19279-3665-4240-a8fe-78671d6f0af8.png)
