From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.11] tsm-client: 8.1.8.0 -> 8.1.13.3 (security update)
Date: Sat, 15 Jan 2022 11:12:22 +0000
Message-ID: <150590.c1013663821@nixpkgs.nixlore.dev>
In-Reply-To: <150590@nixpkgs.nixlore.dev>
References: <150590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150590#issuecomment-1013663821
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another update due to log4j, backported from https://github.com/NixOS/nixpkgs/pull/138386 .

* update `tsm-client` to yesterday's release 8.1.13.3, which contains further log4j-related fixes according to their security bulletin
* rebase onto fresh `release-21.11` (8e82ab3a62f308dce3193b2c4e21969dd41f987c)

Tested the new package to backup files to a TSM server: It works without problems.
