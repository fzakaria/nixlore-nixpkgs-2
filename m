From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Mon, 23 Nov 2020 20:38:42 +0000
Message-ID: <104694.c732413193@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-732413193
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you may have to do some heavy patching for kivy to work well with nix (as in, patch all the locations, and potentially have to regenerate that patch every package update) as normal dll calls will not work.

As far as I tested with a friend's project using this, it seems to work. It probably doesn't use all of Kivy's features though, so some stuff might be broken, but we can always open fixup PRs later on as we discover features that do not work.
