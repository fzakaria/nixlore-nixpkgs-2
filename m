From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] standardnotes: 3.8.18 -> 3.9.5
Date: Tue, 14 Dec 2021 15:55:27 +0000
Message-ID: <148518.rc768807092@nixpkgs.nixlore.dev>
In-Reply-To: <148518.rc762497689@nixpkgs.nixlore.dev>
References: <148518@nixpkgs.nixlore.dev> <148518.rc762497689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148518#discussion_r768807092
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/standardnotes/default.nix b/pkgs/applications/editors/standardnotes/default.nix
> @@ -2,18 +2,18 @@
> [...]
>    }.${stdenv.hostPlatform.system};
>  
>    sha256 = {
> -    i386-linux = "1xiypsmvpk8i6kab862pipbdfb0y5d5355hdwjmva7v7g26aa7h7";
> -    x86_64-linux = "03qlxlgyypnvcr40jh6i4wriyax2jbfhrb798cq0n7qlc1y4pg8r";
> +    i686-linux = "sha256-7Mo8ELFV6roZ3IYWBtB2rRDAzJrq4ht9f1v6uohsauw=";
> +    x86_64-linux = "sha256-9VPYII9E8E3yL7UuU0+GmaK3qxWX4bwfACDl7F7sngo=";
>    }.${stdenv.hostPlatform.system};

If you are not sure why and how to add the throw, maybe just check https://github.com/NixOS/nixpkgs/pull/143647#discussion_r739261918.
