From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: Allow read access to /etc
Date: Wed, 22 Dec 2021 09:33:30 +0000
Message-ID: <151642.c999426383@nixpkgs.nixlore.dev>
In-Reply-To: <151642@nixpkgs.nixlore.dev>
References: <151642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151642#issuecomment-999426383
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, my impression is that nix-defined service units are preferable in nixpkgs. Plus, the unit defined here is a little bit more safety-conscious (thanks to the `BindReadOnlyPaths` definition) and flexible (composing nicely with the settings). That said, I'd be ok with either solution, but this one-line diff restores all the functionality that I could test (:
