From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unvanquished: init at 0.52.0
Date: Fri, 09 Apr 2021 19:41:07 +0000
Message-ID: <118921.rc610866408@nixpkgs.nixlore.dev>
In-Reply-To: <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
References: <118921@nixpkgs.nixlore.dev> <118921.patch.758c87007c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118921#discussion_r610866408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/unvanquished/default.nix b/pkgs/games/unvanquished/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    # for 0.52, this will be:
> +    #for d in dist/icons/*; do
> +    #  install -Dm0644 -t $out/usr/share/icons/hicolor/$(basename $d)/apps/ $d/unvanquished.png
> +    #done
> +    '';
> +  meta = {
> +    platform = "x86_64-linux";
> +    description = "A fast paced, first person strategy game";

Missing maintainer.
