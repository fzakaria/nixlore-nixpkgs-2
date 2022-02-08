From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airsonic: fix services.airsonic.listenAddress doc
Date: Tue, 08 Feb 2022 20:20:01 +0000
Message-ID: <158421.rc802025354@nixpkgs.nixlore.dev>
In-Reply-To: <158421.rc800265522@nixpkgs.nixlore.dev>
References: <158421@nixpkgs.nixlore.dev> <158421.rc800265522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158421#discussion_r802025354
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -38,9 +38,6 @@ in {
>          default = "127.0.0.1";
>          description = ''
>            The host name or IP address on which to bind Airsonic.
> -          Only relevant if you have multiple network interfaces and want

Added your quote: https://github.com/NixOS/nixpkgs/pull/158421/commits/00a0c8ba0978dfb3e6af13899a2015bfddadc29e
