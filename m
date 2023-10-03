From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix build without cloud support
Date: Tue, 03 Oct 2023 16:24:31 +0000
Message-ID: <258801.rc1344397292@nixpkgs.nixlore.dev>
In-Reply-To: <258801.rc1344376922@nixpkgs.nixlore.dev>
References: <258801@nixpkgs.nixlore.dev> <258801.rc1344376922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258801#discussion_r1344397292
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10213,6 +10213,10 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreFoundation IOKit;
>      protobuf = protobuf3_21;
>    };
> +  netdataCloud = netdata.override {
> +    withCloud = true;

Fixed.
