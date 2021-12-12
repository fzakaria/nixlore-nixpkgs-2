From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [backport release-21.11] unifi6: 6.5.53 -> 6.5.54, nixos/unifi: Apply log4j2 mitigation
Date: Sun, 12 Dec 2021 22:26:49 +0000
Message-ID: <150425.rc767337000@nixpkgs.nixlore.dev>
In-Reply-To: <150425.patch.b3213c1520ca@nixpkgs.nixlore.dev>
References: <150425@nixpkgs.nixlore.dev> <150425.patch.b3213c1520ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150425#discussion_r767337000
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
> @@ -52,7 +52,7 @@ in rec {
>    };
>  
>    unifi6 = generic {
> -    version = "6.4.54";

The old version here doesn't match the version in the commit message. Is that intentional?
