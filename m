From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ios-deploy: move out of nodePackages
Date: Mon, 20 Jul 2020 17:07:31 +0000
Message-ID: <93541.rc457562832@nixpkgs.nixlore.dev>
In-Reply-To: <93541.patch.10aa776340cc@nixpkgs.nixlore.dev>
References: <93541@nixpkgs.nixlore.dev> <93541.patch.10aa776340cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93541#discussion_r457562832
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -43,17 +43,6 @@ let
>        name = "bitwarden-cli-${drv.version}";
>      });
>  
> -    ios-deploy = super.ios-deploy.override (drv: {

Please also remove it from the json file.
