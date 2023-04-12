From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: Update for GNOME 44
Date: Wed, 12 Apr 2023 21:22:41 +0000
Message-ID: <225381.c1505967140@nixpkgs.nixlore.dev>
In-Reply-To: <225381@nixpkgs.nixlore.dev>
References: <225381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225381#issuecomment-1505967140
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for `gnome38Extensions`. The idea is that `gnomeExtensions` is the "curated" set, but keeping the others does not cost us anything. Also the original idea was to only have the latest versions in `gnomeExtensions`, but this got extended to the last three because most extensions still work and we don't want to break eval too much.

I'm open for removing extension sets if their Gnome version is both EOL by upstream and beyond NixOS oldstable. But IMO that's a different discussion than what to do with the patches.
