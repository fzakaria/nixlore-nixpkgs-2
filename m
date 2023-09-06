From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Wed, 06 Sep 2023 22:05:41 +0000
Message-ID: <253579.rc1317878587@nixpkgs.nixlore.dev>
In-Reply-To: <253579.rc1317266952@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.rc1317266952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1317878587
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "zcfan";
> +    rev = version;
> +    hash = "sha256-XngchR06HP2iExKJVe+XKBDgsv98AEYWOkl1a/Hktgs=";
> +  };
> +
> +  doInstallCheck = true;
> +
> +  configurePhase = ''

Does fit better there

https://github.com/NixOS/nixpkgs/pull/253579/commits/1d558d148854d28354aa5b8279b43a2442f1aac9
