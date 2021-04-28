From: "drodriguez" <drodriguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Wed, 28 Apr 2021 00:18:07 +0000
Message-ID: <118781.c828046443@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-828046443
X-GitHub-Login: drodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I will see if we can use the `overrideAttrs` effectively (this is not just one machine, but a fleet). I would prefer to keep the Nix default behaviour in most of the files (just not in the files I know it is wrong).

I think your proposal of skipping files should be file (there's already one `find` where all the `.cmake` files are found), and probably it will be fine to not to apply to all the file (hopefully there's no false positives).
