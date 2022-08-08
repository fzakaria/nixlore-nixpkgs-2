From: "Ferdi265" <Ferdi265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-mirror: 0.11.2 -> 0.12.1
Date: Mon, 08 Aug 2022 22:46:50 +0000
Message-ID: <184137.c1208695982@nixpkgs.nixlore.dev>
In-Reply-To: <184137@nixpkgs.nixlore.dev>
References: <184137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184137#issuecomment-1208695982
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! `wl-mirror` maintainer here. This update contains man pages and without adding an extra dependency those won't be built.

NixOS probably wants the man pages (or at least wants them as an optional thing), so the package should contain them.

I noticed too late that you already added this PR, my manual update to the new version with added man pages is in #185736.
