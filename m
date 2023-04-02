From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Sun, 02 Apr 2023 06:54:14 +0000
Message-ID: <220761.rc1155253084@nixpkgs.nixlore.dev>
In-Reply-To: <220761.rc1139364506@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.rc1139364506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1155253084
X-GitHub-Login: elesiuta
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

Thanks! I got it working and pushed the changes
