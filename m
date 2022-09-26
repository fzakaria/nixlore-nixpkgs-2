From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.aiofile: init at 3.8.0
Date: Mon, 26 Sep 2022 22:57:12 +0000
Message-ID: <192505.rc980579434@nixpkgs.nixlore.dev>
In-Reply-To: <192505.rc979049367@nixpkgs.nixlore.dev>
References: <192505@nixpkgs.nixlore.dev> <192505.rc979049367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192505#discussion_r980579434
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logging-journald/default.nix b/pkgs/development/python-modules/logging-journald/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-U6kqAvMSyLDbThc6wAN/ri0vmt/vAxgFFZT65Csbpss=";
> +  };
> +
> +  # Circular dependency with aiomisc
> +  doCheck = false;

Good point. I will add it my todo list. I'm going to merge it as the `bimer-connected` update would be required for the next Home Assistant update.
