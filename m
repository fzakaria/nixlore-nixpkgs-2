From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcfly: 0.5.8 -> 0.5.9
Date: Mon, 30 Aug 2021 01:20:07 +0000
Message-ID: <136133.rc698105395@nixpkgs.nixlore.dev>
In-Reply-To: <136133.patch.1a1a45193c1a@nixpkgs.nixlore.dev>
References: <136133@nixpkgs.nixlore.dev> <136133.patch.1a1a45193c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136133#discussion_r698105395
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mcfly/default.nix b/pkgs/tools/misc/mcfly/default.nix
> @@ -2,30 +2,21 @@
> [...]
> +    sha256 = "0i3qjgq1b8h3bzc7rxa60kq1yc2im9m6dgzrvial086a1zk8s81r";
>    };
>  
> -  postInstall = ''
> -    substituteInPlace mcfly.bash --replace '$(which mcfly)' $out/bin/mcfly
> -    substituteInPlace mcfly.zsh  --replace '$(which mcfly)' $out/bin/mcfly
> -    substituteInPlace mcfly.fish --replace '(which mcfly)' $out/bin/mcfly
> -    install -Dm644 -t $out/share/mcfly mcfly.bash

I couldn't find in the release where those were not needed anymore.
Where those not needed from the begining ?
I looked upstream and those files are still there.
Does mcfly work properly without those ?
