From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snekim: init at 1.2.0
Date: Sat, 05 Nov 2022 12:05:03 +0000
Message-ID: <199681.c1304521176@nixpkgs.nixlore.dev>
In-Reply-To: <199681@nixpkgs.nixlore.dev>
References: <199681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199681#issuecomment-1304521176
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It with `steam-run ./result/bin/snekim`, tho the nim's std/appdirs thinks the home directory is at `/homeless-shelter`?

That was fixed by not determining the home directory path at compile time.
