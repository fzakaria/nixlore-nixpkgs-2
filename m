From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Sat, 01 Apr 2023 00:13:54 +0000
Message-ID: <220761.rc1155019237@nixpkgs.nixlore.dev>
In-Reply-To: <220761.rc1139364506@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.rc1139364506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1155019237
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    dbus-python
> +    requests
> +    pandas
> +    plotly
> +    dash
> +  ];
> +
> +  serviceFile = ''

Thats also fine.

I would recommend to look at a nixos service which does not have many options or is very long https://github.com/NixOS/nixpkgs/blob/bef33b1411413f7ae3cc3b93239d5ee096cfba60/nixos/modules/hardware/logitech.nix#L75
