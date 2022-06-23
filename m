From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interlock: 2016.04.13 -> 2020.03.05
Date: Thu, 23 Jun 2022 21:34:41 +0000
Message-ID: <176763.rc905489185@nixpkgs.nixlore.dev>
In-Reply-To: <176763.rc905436590@nixpkgs.nixlore.dev>
References: <176763@nixpkgs.nixlore.dev> <176763.rc905436590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176763#discussion_r905489185
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/interlock/default.nix b/pkgs/servers/interlock/default.nix
> @@ -1,27 +1,26 @@
> [...]
> -
> -  subPackages = [ "./cmd/interlock" ];
> +  version = "2020.03.05";
>  
>    src = fetchFromGitHub {
> -    inherit rev;
> -    owner = "inversepath";
> +    owner = "usbarmory";

The original repo now redirects to it, so I've updated the input.
