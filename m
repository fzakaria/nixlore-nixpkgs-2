From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: re-add USE_SYSTEM_FREETYPE functionality
Date: Sat, 12 Aug 2023 22:20:29 +0000
Message-ID: <248753.c1676124917@nixpkgs.nixlore.dev>
In-Reply-To: <248753@nixpkgs.nixlore.dev>
References: <248753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248753#issuecomment-1676124917
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: I also noticed that we aren't running MuseScore's cmake tests, could it be possible to get those running at some point?

Simply setting `doCheck = true;` is worth trying.
