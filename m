From: "allusive-dev" <allusive-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom-allusive: init for 0.3.1
Date: Mon, 09 Oct 2023 04:55:10 +0000
Message-ID: <258711.rc1349860350@nixpkgs.nixlore.dev>
In-Reply-To: <258711.rc1349859261@nixpkgs.nixlore.dev>
References: <258711@nixpkgs.nixlore.dev> <258711.rc1349859261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258711#discussion_r1349860350
X-GitHub-Login: allusive-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/picom/picom-allusive.nix b/pkgs/applications/window-managers/picom/picom-allusive.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "picom-allusive";
> +    rev = version;
> +    hash = "sha256-lk4Ll0mi9h3BAqwgOzFQw4WYKnSW9XTl3PjoK2E4WKg=";
> +  };
> +
> +  postInstall = ''
> +    chmod +x $out/bin/picom-trans
> +  '' + oldAttrs.postInstall;

I have no idea what you are saying. Can you please explain it more simply?
