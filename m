From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiltfive: init at 1.3.2
Date: Mon, 12 Jun 2023 09:43:43 +0000
Message-ID: <236695.rc1226383205@nixpkgs.nixlore.dev>
In-Reply-To: <236695.rc1225993579@nixpkgs.nixlore.dev>
References: <236695@nixpkgs.nixlore.dev> <236695.rc1225993579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236695#discussion_r1226383205
X-GitHub-Login: q3k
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

Right, but what is the reason to not do this? I'll gladly change things around, but I'd prefer to know what is the reasoning behind this so that I can then explain the same thing to others :).
