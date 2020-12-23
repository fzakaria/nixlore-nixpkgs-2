From: "nima2007" <nima2007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zchunk: 1.1.6-> 1.1.8 & Add darwin support
Date: Wed, 23 Dec 2020 06:16:45 +0000
Message-ID: <107443.rc547697043@nixpkgs.nixlore.dev>
In-Reply-To: <107443.rc547690561@nixpkgs.nixlore.dev>
References: <107443@nixpkgs.nixlore.dev> <107443.rc547690561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107443#discussion_r547697043
X-GitHub-Login: nima2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zchunk/darwin.patch b/pkgs/development/libraries/zchunk/darwin.patch
> @@ -0,0 +1,26 @@
> +diff --git a/meson.build b/meson.build

I am seeing both the endian and argp problems mentioned in that issue, but I don't see a fix in any commits. It looks like someone figured it out without making a pull request. So yes, it would make sense for me to make a pull request there too, and then eventually remove the patch here.
