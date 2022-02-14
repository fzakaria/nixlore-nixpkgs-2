From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airsonic: fix services.airsonic.listenAddress doc
Date: Mon, 14 Feb 2022 21:35:45 +0000
Message-ID: <158421.rc806257731@nixpkgs.nixlore.dev>
In-Reply-To: <158421.rc800265522@nixpkgs.nixlore.dev>
References: <158421@nixpkgs.nixlore.dev> <158421.rc800265522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158421#discussion_r806257731
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -38,9 +38,6 @@ in {
>          default = "127.0.0.1";
>          description = ''
>            The host name or IP address on which to bind Airsonic.
> -          Only relevant if you have multiple network interfaces and want

Cool, LGTM
