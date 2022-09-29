From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 29 Sep 2022 15:23:43 +0000
Message-ID: <192285.rc983690959@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982805283@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982805283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983690959
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      build/webpack.prod.conf.js
> +  '';
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    export HOME="$PWD/tmp"
> +    mkdir -p $HOME

Corrected as suggested.
