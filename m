From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Wed, 12 Aug 2020 16:00:19 +0000
Message-ID: <95098.c672962906@nixpkgs.nixlore.dev>
In-Reply-To: <95098@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#issuecomment-672962906
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are still doing far too much work that should be done by `autoreconfHook` and `wrapGAppsHook`. I made a short example in the direction I meant:

https://gist.github.com/danieldk/acfd76fb510803a8ec68f7a58f6cc053

It compiles and runs, but I didn't test it (it may require more dependencies for all functionality to work). Just meant as an example to show how these hooks work.
