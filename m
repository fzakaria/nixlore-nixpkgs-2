From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [21.05] tsm-client: 8.1.8.0 -> 8.1.13.3 (security update)
Date: Sat, 15 Jan 2022 11:16:11 +0000
Message-ID: <150591.c1013664276@nixpkgs.nixlore.dev>
In-Reply-To: <150591@nixpkgs.nixlore.dev>
References: <150591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150591#issuecomment-1013664276
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed another update due to log4j, backported from https://github.com/NixOS/nixpkgs/pull/138386 .

* update `tsm-client` to yesterday's release 8.1.13.3, which contains further log4j-related fixes according to their security bulletin
* rebase onto fresh `release-21.05` (df123677560db3b0db7c19d71981b11091fbeaf6)

Tested the new package to backup files to a TSM server: It works without problems.

Is this pull request still needed?  I think NixOS 21.05 is already end-of-life.  However, merging this won't cause any Hydra rebuilds since `tsm-client` is non-free software, so merging it shouldn't hurt (and might help `tsm-client` users that haven't managed to update yet).
