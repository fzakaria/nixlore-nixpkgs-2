From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Mon, 20 Mar 2023 05:37:25 +0000
Message-ID: <220761.rc1141641573@nixpkgs.nixlore.dev>
In-Reply-To: <220761.rc1139364506@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev> <220761.rc1139364506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#discussion_r1141641573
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

Sorry I'm not sure how to make this service file into a nixos module, I did change fetchPypi to fetchurl so that it can grab the service file directly from the source repo though which is how I see most packages do it, is that alright or am I still missing something?
