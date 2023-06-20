From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: pin icu to 72, fix timezone issue
Date: Tue, 20 Jun 2023 20:42:53 +0000
Message-ID: <238700.c1599467275@nixpkgs.nixlore.dev>
In-Reply-To: <238700@nixpkgs.nixlore.dev>
References: <238700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238700#issuecomment-1599467275
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can backport this, if it helps users. I already had to relax the constraint for Firefox 115+, because it already requires icu73.

I would ask you to check out https://github.com/NixOS/nixpkgs/pull/238309, to see if `firefox-beta` which relies on `icu73`, shows the same problem.
