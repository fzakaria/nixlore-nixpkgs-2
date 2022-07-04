From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] eventstore: 5.0.8 -> 21.10.5, refactor to use buildDotnetModule
Date: Mon, 04 Jul 2022 11:07:41 +0000
Message-ID: <179187.rc912894097@nixpkgs.nixlore.dev>
In-Reply-To: <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
References: <179187@nixpkgs.nixlore.dev> <179187.patch.ffb2d716f483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179187#discussion_r912894097
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/eventstore/default.nix b/pkgs/servers/nosql/eventstore/default.nix
> @@ -76,5 +83,4 @@ stdenv.mkDerivation rec {
>      maintainers = with lib.maintainers; [ puffnfresh ];

Might as well add youself here.
