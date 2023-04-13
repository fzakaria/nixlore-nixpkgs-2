From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Thu, 13 Apr 2023 18:46:56 +0000
Message-ID: <217060.c1507456755@nixpkgs.nixlore.dev>
In-Reply-To: <217060@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#issuecomment-1507456755
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for reviewing! I'm responding to a couple comments about syndom here.

I forgot to leave a comment before, but I'm not 100% on who should be a maintainer of syndom, I'm still learning Nix packaging and stopped using gnome-feeds as my main RSS reader, so I'm not sure I'd be the best choice. I can add myself to the maintainers list if there *must* be someone.

Syndom is tailor-made to gnome-feeds, so packaging it where listparser was might make sense especially when the creator of gnome-feeds adds features to it when needed by gnome-feeds without a version bump (see [56259b86](https://gitlab.com/gabmus/gnome-feeds/-/commit/56259b869619431c75aa45df06d537c21532bc69)). I'm also don't know how to convert a package with python bindings to a python package like you suggested.
