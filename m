From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Fri, 08 Oct 2021 21:42:58 +0000
Message-ID: <140168.c939131967@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-939131967
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure how practical that is for 21.11, but I think we could actually mark Python 2 as insecure for 22.05.

+1 for that :)

> The biggest issue is Chromium, but I believe it should be possible to build Chromium with Python 3 instead of Python 2 (that said, i didn't actually test that because well, it's Chromium). At least https://github.com/chromium/chromium/blob/master/docs/python3_migration.md suggests that it's possible to build Chromium with Python 3.

Yes, it should be possible to build Chromium without Python 2 but it likely requires some additional changes/patches (might already be available from other Linux distros). I recently started working on this: #141027. Unfortunately, I currently lack time and the long iteration cycles don't help but I hope to get it working within a few weeks (help is of course welcome).
So hopefully Chromium should be no blocker, at least not for long (and we should be able to use hacks to mark Python 2 as insecure but still allow it for important builds were it is only required during build time).
