From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 22 Jan 2023 01:08:22 +0000
Message-ID: <211172.rc1083375518@nixpkgs.nixlore.dev>
In-Reply-To: <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.patch.8afd75313dc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083375518
X-GitHub-Login: SuperSandro2000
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

IMO those throws should stay in this file.
