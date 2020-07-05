From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chocolate-doom: fixed CVE-2020-14983
Date: Sun, 05 Jul 2020 12:07:04 +0000
Message-ID: <92235.rc449870118@nixpkgs.nixlore.dev>
In-Reply-To: <92235.rc449744395@nixpkgs.nixlore.dev>
References: <92235@nixpkgs.nixlore.dev> <92235.rc449744395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92235#discussion_r449870118
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/chocolate-doom/default.nix b/pkgs/games/chocolate-doom/default.nix
> @@ -11,12 +11,15 @@ stdenv.mkDerivation rec {
>      sha256 = "0ajzb767wyj8vzhjpsmgslw42b0155ji4alk26shxl7k5ijbzn0j";
>    };
>  
> +  patches = [ ./CVE-2020-14983.patch ];

I'm not sure honestly. When upstream linked to the fix for CVE-2020-14983 they included it, so I included it.
