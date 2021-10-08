From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Fri, 08 Oct 2021 08:46:12 +0000
Message-ID: <140168.c938460779@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-938460779
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From the Python perspective I would want to finally get rid of python2. We have been keeping it alive for NixOps 1.7, but I was assured that it would be dropped in time for 21.11.

I'm not sure how practical that is for 21.11, but I think we could actually mark Python 2 as insecure for 22.05. The biggest issue is Chromium, but I believe it should be possible to build Chromium with Python 3 instead of Python 2 (that said, i didn't actually test that because well, it's Chromium). At least https://github.com/chromium/chromium/blob/master/docs/python3_migration.md suggests that it's possible to build Chromium with Python 3.
