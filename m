From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 2021.1.1 -> 2021.1.2
Date: Thu, 14 Jan 2021 22:52:01 +0000
Message-ID: <109398.rc557750391@nixpkgs.nixlore.dev>
In-Reply-To: <109398.rc557676889@nixpkgs.nixlore.dev>
References: <109398@nixpkgs.nixlore.dev> <109398.rc557676889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109398#discussion_r557750391
X-GitHub-Login: mweinelt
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

You disabled the package for python >= 3.8. Fixed in https://github.com/NixOS/nixpkgs/pull/109398/commits/db1cc4704d068d200895433f862b40fbf55126f5.
