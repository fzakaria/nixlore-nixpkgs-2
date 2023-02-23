From: "souxd" <souxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper: add curl and libxml2 ld_library_path deps
Date: Thu, 23 Feb 2023 21:49:56 +0000
Message-ID: <213500.c1442476004@nixpkgs.nixlore.dev>
In-Reply-To: <213500@nixpkgs.nixlore.dev>
References: <213500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213500#issuecomment-1442476004
X-GitHub-Login: souxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why, but trying to browse the Reapack repos packages actually crashes REAPER.

Maybe missing deps?
https://reapack.com/ says it depends on
`REAPER 5.20+ (6.04 or later recommended). libcurl, libstdc++ for GCC 7.1+, libxml2 2.6+, OpenSSL 1.1, 3 or compatible and SQLite3.`

EDIT: I added sqlite and openssl to LD_LIBRARY_PATH but seems like missing deps isn't the issue. I don't think it's an issue with reapack specifically because i also experience crashes scrolling some menus on REAPER.

EDIT 2: It only happens when i have something other than the browse packages popup tiled (i'm using Sway). Sorry for the false alarm
