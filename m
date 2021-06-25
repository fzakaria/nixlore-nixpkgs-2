From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinywl: init at 0.14.0
Date: Fri, 25 Jun 2021 19:27:15 +0000
Message-ID: <128011.rc658990527@nixpkgs.nixlore.dev>
In-Reply-To: <128011.rc657941613@nixpkgs.nixlore.dev>
References: <128011@nixpkgs.nixlore.dev> <128011.rc657941613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128011#discussion_r658990527
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/tinywl/default.nix b/pkgs/applications/window-managers/tinywl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    mkdir -p $out/bin
> +    cp tinywl $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/swaywm/wlroots/tree/master/tinywl";
> +    description = ''"minimum viable product" Wayland compositor based on wlroots.'';

Ah yes I agree.  I thought we had a rule against starting with an article but it appears I was mistaken.
