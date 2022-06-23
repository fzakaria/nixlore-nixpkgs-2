From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chkservice: init at 0.3
Date: Thu, 23 Jun 2022 13:24:54 +0000
Message-ID: <178727.rc905018987@nixpkgs.nixlore.dev>
In-Reply-To: <178727.patch.83f0ce01044d@nixpkgs.nixlore.dev>
References: <178727@nixpkgs.nixlore.dev> <178727.patch.83f0ce01044d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178727#discussion_r905018987
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/chkservice/default.nix b/pkgs/tools/admin/chkservice/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    systemd
> +    ncurses
> +  ];
> +
> +  hardeningDisable = [ "format" ];

Maybe it would be worth adding there is a build issue with this hardening feature enabled
