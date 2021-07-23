From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [21.05] zfsUnstable: 2.1.0-rc5 -> 2.1.0
Date: Fri, 23 Jul 2021 16:20:21 +0000
Message-ID: <131238.c885751203@nixpkgs.nixlore.dev>
In-Reply-To: <131238@nixpkgs.nixlore.dev>
References: <131238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131238#issuecomment-885751203
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it should be even ok to do this for zfsStable ok. At least we used to handle it this way since newer linux kernel are also backported on a regular base.

I think there was some cli changes, but they were for rarely-used commands.

However, I also don't want people bitten by the fact that it changed
