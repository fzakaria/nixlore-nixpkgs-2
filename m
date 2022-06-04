From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nitter is outdated
Date: Sat, 04 Jun 2022 14:59:02 +0000
Message-ID: <176216.c1146628954@nixpkgs.nixlore.dev>
In-Reply-To: <176216@nixpkgs.nixlore.dev>
References: <176216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176216#issuecomment-1146628954
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that Nitter is a rolling-release software, there is no "stable" versions so it is quite hard to know when to update.
I am not against updating if you believe that the new version brings interesting changes or fixes.

It seems that in the new version:
 - There are some changes on how video playback is handled. MP4 videos are now preferred over m3u8 when proxyVideos is off.
 - Dependencies are updated to markdown#a661c26, karax#5498909 and zippy#0.9.9 (https://github.com/zedeus/nitter/commit/93f605f4fe9f0787e3dd618cba85130b9cba2438). We might need to also update these in nixpkgs.

If you open a pull request I will happily review it.
