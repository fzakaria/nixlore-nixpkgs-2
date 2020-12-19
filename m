From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Sat, 19 Dec 2020 18:44:18 +0000
Message-ID: <97145.rc546269719@nixpkgs.nixlore.dev>
In-Reply-To: <97145.patch.2ee35e1fcecd@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev> <97145.patch.2ee35e1fcecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#discussion_r546269719
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -83,7 +83,7 @@ rec {
>          if final.isAarch32 then "arm"
>          else if final.isAarch64 then "arm64"
>          else if final.isx86_32 then "x86"
> -        else if final.isx86_64 then "ia64"

wat! :)
