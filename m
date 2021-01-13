From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gps3: init at 0.33.3
Date: Wed, 13 Jan 2021 15:48:37 +0000
Message-ID: <109284.rc556623233@nixpkgs.nixlore.dev>
In-Reply-To: <109284.patch.74b72827820b@nixpkgs.nixlore.dev>
References: <109284@nixpkgs.nixlore.dev> <109284.patch.74b72827820b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109284#discussion_r556623233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
> @@ -897,7 +897,7 @@
>      "vera" = ps: with ps; [ ]; # missing inputs: pyvera
>      "verisure" = ps: with ps; [ jsonpath ]; # missing inputs: vsure
>      "versasense" = ps: with ps; [ ]; # missing inputs: pyversasense
> -    "version" = ps: with ps; [ pyhaversion ];
> +    "version" = ps: with ps; [ ]; # missing inputs: pyhaversion

I think this is an accident.
