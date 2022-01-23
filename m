From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.manta: add completion
Date: Sun, 23 Jan 2022 16:01:18 +0000
Message-ID: <155921.rc790296326@nixpkgs.nixlore.dev>
In-Reply-To: <155921.rc790179448@nixpkgs.nixlore.dev>
References: <155921@nixpkgs.nixlore.dev> <155921.rc790179448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155921#discussion_r790296326
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -199,6 +199,25 @@ let
>        '';
>      };
>  
> +    manta = super.manta.override {
> +      nativeBuildInputs = [ pkgs.nodejs-12_x pkgs.nodePackages.json ];

Thanks a lot, so much more elegant with `installShellCompletion`
