From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpc_1: drop
Date: Tue, 01 Nov 2022 16:00:41 +0000
Message-ID: <198637.rc1010606163@nixpkgs.nixlore.dev>
In-Reply-To: <198637.rc1010446267@nixpkgs.nixlore.dev>
References: <198637@nixpkgs.nixlore.dev> <198637.rc1010446267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198637#discussion_r1010606163
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -912,6 +912,7 @@ mapAliases ({
>    minetestclient_4 = throw "minetestclient_4 has been removed from Nixpkgs; current version is available at minetest or minetestclient"; # added 2022-02-01
>    minetestserver_4 = throw "minetestserver_4 has been removed from Nixpkgs; current version is available at minetestserver"; # added 2022-02-01
>    minetime = throw "minetime has been removed from nixpkgs, because it was discontinued 2021-06-22"; # Added 2021-10-14
> +  miniupnpc_1 = throw "miniupnpc_1 has been removed"; # Added 2022-10-30

Adressed in d7788c73037f9eeb721e9ec587f5d6987490afc6
