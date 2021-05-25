From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Tue, 25 May 2021 10:13:03 +0000
Message-ID: <124333.c847741628@nixpkgs.nixlore.dev>
In-Reply-To: <124333@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#issuecomment-847741628
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar: Thanks for all the tips!

I removed gdl, added pillow for jpg export, and changed from gtkspell to gspell.

I tried to test spell check, but I didn't get the right dictionary installed yet, so it's not been verified.

I also pulled in your lib2geom patch, and updated it to the version used in inkscape 1.1. I tested that lib2geom built after this update. Unfortunately, when I tried to add it as a build dep for inkscape, I start seeing undefined references for double_conversion. Maybe you have a suggestion for this?
