From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Wed, 03 Aug 2022 20:58:55 +0000
Message-ID: <185049.c1204476905@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1204476905
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mweinelt We need a timestamp when things are marked broken -> is a commit not good enough with git blame? It has a timestamp by itself. Anyway, should also be easy to add a date after the broken = <platform>.

The idea here was to reuse the way we handle it for aliases. I'm open to other solutions of course.
