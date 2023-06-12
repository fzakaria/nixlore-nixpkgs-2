From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Mon, 12 Jun 2023 09:25:38 +0000
Message-ID: <236695.rc1226359512@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225993462@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225993462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1226359512
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tiltfive/control-panel.nix b/pkgs/games/tiltfive/control-panel.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    mkdir -p $dest/lib
> +    install -Dm755 lib/* $dest/lib/
> +
> +    install -Dm755 control_panel $dest/
> +
> +
> +    popd

I spersonally find the version with whitespace more readable. Is there a concrete style recommendation to avoid newlines in this case?
