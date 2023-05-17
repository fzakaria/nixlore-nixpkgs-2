From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport 22.11] linux: patch to fix MAP_32BIT crashes, e.g. Haskell
Date: Wed, 17 May 2023 12:06:24 +0000
Message-ID: <232410.c1551273574@nixpkgs.nixlore.dev>
In-Reply-To: <232410@nixpkgs.nixlore.dev>
References: <232410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232410#issuecomment-1551273574
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I was a bit hesitant to backport initially, but it's been running on a number of systems now, and the patch has been queued for the upcoming releases. I think it's good to go now for NixOS stable too.

@ofborg build linux_6_1
@ofborg build linux_6_2
@ofborg build linux_6_3
@ofborg build linux_testing
