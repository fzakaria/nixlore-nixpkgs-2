From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacki3: init at 1.0.0
Date: Wed, 23 Feb 2022 14:00:01 +0000
Message-ID: <161519.rc812919424@nixpkgs.nixlore.dev>
In-Reply-To: <161519.patch.623980a5a7ba@nixpkgs.nixlore.dev>
References: <161519@nixpkgs.nixlore.dev> <161519.patch.623980a5a7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161519#discussion_r812919424
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/stacki3/default.nix b/pkgs/misc/stacki3/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    hash = "sha256-MzU5YOhL2PvBFAZVfXYQbXAZ/PhOUQg1lX/qnPo/mqY=";
> +  };
> +
> +  pyproject  = ./pyproject.toml;
> +  poetrylock = ./poetry.lock;
> +
> +  meta = with lib; {
> +    description = "Stack layout for i3/sway wm";

Missing homepage
