From: "ChanceHarrison" <ChanceHarrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.7.1 -> 0.9.0
Date: Tue, 03 Jan 2023 06:02:14 +0000
Message-ID: <202559.rc1060296200@nixpkgs.nixlore.dev>
In-Reply-To: <202559.patch.f6b16324f73d@nixpkgs.nixlore.dev>
References: <202559@nixpkgs.nixlore.dev> <202559.patch.f6b16324f73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202559#discussion_r1060296200
X-GitHub-Login: ChanceHarrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/ferretdb/default.nix b/pkgs/servers/nosql/ferretdb/default.nix
> @@ -5,7 +5,7 @@
>  
>  buildGoModule rec {
>    pname = "ferretdb";
> -  version = "0.7.1";
> +  version = "0.8.0";

Changing the version means that the SRI hashes for the GitHub fetch (line 14) and the Go dependencies (line 22) need to change accordingly as well.
