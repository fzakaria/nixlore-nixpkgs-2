From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.11] tsm-client: 8.1.8.0 -> 8.1.13.3 (security update)
Date: Thu, 06 Jan 2022 10:24:38 +0000
Message-ID: <150590.c1006450443@nixpkgs.nixlore.dev>
In-Reply-To: <150590@nixpkgs.nixlore.dev>
References: <150590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150590#issuecomment-1006450443
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another update due to log4j, backported from https://github.com/NixOS/nixpkgs/pull/138386 .

* update `tsm-client` to yesterday's release 8.1.13.2, which contains further log4j-related fixes according to their security bulletin
* rebase onto fresh `release-21.11` (d3179446efde6bc6f5b01f18438b9131fe8f1741)

Tested the new package to backup files to a TSM server: It works without problems.
