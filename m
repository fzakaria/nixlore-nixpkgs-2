From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cacert: fix certificate denylist
Date: Tue, 01 Dec 2020 17:55:27 +0000
Message-ID: <105568.rc533609945@nixpkgs.nixlore.dev>
In-Reply-To: <105568.patch.87f46764926f@nixpkgs.nixlore.dev>
References: <105568@nixpkgs.nixlore.dev> <105568.patch.87f46764926f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105568#discussion_r533609945
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -117,7 +117,7 @@ stdenv.mkDerivation {
>      homepage = "https://curl.haxx.se/docs/caextract.html";
>      description = "A bundle of X.509 certificates of public Certificate Authorities (CA)";
>      platforms = platforms.all;
> -    maintainers = with maintainers; [ fpletz ];
> +    maintainers = with maintainers; [ andir fpletz ];

I'll add myself as well, I have opinions here too it turns out...
