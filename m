From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 22 Jan 2023 05:57:58 +0000
Message-ID: <211172.rc1083395580@nixpkgs.nixlore.dev>
In-Reply-To: <211172.rc1083375518@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.rc1083375518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083395580
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -46,67 +46,29 @@ let
> [...]
> -
> -  nix_2_6 = throw "nixVersions.nix_2_6 has been removed";
> -
> -  nix_2_7 = throw "nixVersions.nix_2_7 has been removed";
> -
> -  nix_2_8 = throw "nixVersions.nix_2_8 has been removed";
> -
> -  nix_2_9 = throw "nixVersions.nix_2_9 has been removed";

Alright, see 63a6de83ca1149fdc4a9d8930a311c7874315c2a which is as close as I could get.
