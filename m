From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jupyter-console: expose as a tool for launching kernels
Date: Tue, 29 Aug 2023 00:29:24 +0000
Message-ID: <245340.rc1308077369@nixpkgs.nixlore.dev>
In-Reply-To: <245340.rc1276729676@nixpkgs.nixlore.dev>
References: <245340@nixpkgs.nixlore.dev> <245340.rc1276729676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245340#discussion_r1308077369
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/iruby/default.nix b/pkgs/applications/editors/jupyter-kernels/iruby/default.nix
> @@ -2,16 +2,41 @@
> [...]
> +      maintainers = with lib.maintainers; [ costrouc thomasjm ];
> +      platforms   = lib.platforms.unix;
> +    };
> +  };
> +
> +in
> +
> +app.overrideAttrs (oldAttrs: {

Resolved with your suggestions
