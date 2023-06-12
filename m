From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Mon, 12 Jun 2023 09:36:21 +0000
Message-ID: <236695.rc1226373862@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225993579@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225993579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1226373862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tiltfive/control-panel.nix b/pkgs/games/tiltfive/control-panel.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    install -Dm755 control_panel $dest/
> +
> +
> +    popd
> +
> +    mkdir -p $out/share/applications
> +    install -Dm644 usr/share/applications/${pname}.desktop -t $out/share/applications

> This seems to be a fairly common pattern in nixpkgs.

That doesn't mean anything since there is lots of code which wasn't touched in a good amount of time and should be updated.
