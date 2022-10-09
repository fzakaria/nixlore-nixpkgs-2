From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 13.8.0 -> 13.9.1
Date: Sun, 09 Oct 2022 06:48:39 +0000
Message-ID: <194125.rc990743678@nixpkgs.nixlore.dev>
In-Reply-To: <194125.patch.db9f23a12f95@nixpkgs.nixlore.dev>
References: <194125@nixpkgs.nixlore.dev> <194125.patch.db9f23a12f95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194125#discussion_r990743678
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
> @@ -1,33 +1,35 @@
> [...]
>    pname = "mediathekview";
>    src = fetchurl {
>      url = "https://download.mediathekview.de/stabil/MediathekView-${version}-linux.tar.gz";
> -    sha256 = "0zfkwz5psv7m0881ykgqrxwjhadg39c55aj2wpy7m1jdara86c5q";
> +    sha256 = "4BYKkYhl1YjiAZyfNRdV5KQL+dVkL058uhTG892mXUM=";
>    };
>  
> +  buildInputs = [ libglvnd libnotify ];

We shouldn't use building it's when using it in scripts below because I don't think that will be spliced correct anyway
