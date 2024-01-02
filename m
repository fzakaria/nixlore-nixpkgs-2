From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {matrix-synapse-tools.matrix-synapse-diskspace-janitor,nixos/matrix-synapse-diskspace-janitor}: init
Date: Tue, 02 Jan 2024 13:33:51 +0000
Message-ID: <218145.rc1439453618@nixpkgs.nixlore.dev>
In-Reply-To: <218145.rc1118981254@nixpkgs.nixlore.dev>
References: <218145@nixpkgs.nixlore.dev> <218145.rc1118981254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218145#discussion_r1439453618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -356,6 +356,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      synapse-diskspace-janitor = 400; # TODO: change to next sequential before merge!!!!!!!!!!!!!

You can just create a user with users.users.
