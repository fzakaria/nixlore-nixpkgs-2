From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] use latest protobuf (3.12), remove overrides where possible
Date: Thu, 25 Jun 2020 10:20:50 +0000
Message-ID: <91446.rc445457441@nixpkgs.nixlore.dev>
In-Reply-To: <91446.rc445391686@nixpkgs.nixlore.dev>
References: <91446@nixpkgs.nixlore.dev> <91446.rc445391686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91446#discussion_r445457441
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -32,13 +32,6 @@ let
>      (mkOverride "pyowm" "2.10.0"
>        "1xvcv3sbcn9na8cwz21nnjlixysfk5lymnf65d1nqkbgacc1mm4g")
>  
> -    # required by aioesphomeapi
> -    (self: super: {
> -      protobuf = super.protobuf.override {
> -        protobuf = protobuf3_6;

Will move the change to other PR
