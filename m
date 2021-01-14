From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 2021.1.1 -> 2021.1.2
Date: Thu, 14 Jan 2021 20:50:15 +0000
Message-ID: <109398.rc557690366@nixpkgs.nixlore.dev>
In-Reply-To: <109398.rc557676889@nixpkgs.nixlore.dev>
References: <109398@nixpkgs.nixlore.dev> <109398.rc557676889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109398#discussion_r557690366
X-GitHub-Login: fabaff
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

Yes, it looks that way.
