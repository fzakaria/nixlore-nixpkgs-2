From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-gyp: update with python3 support + drop python2 dependency in nss build
Date: Mon, 20 Jul 2020 17:52:31 +0000
Message-ID: <93534.c661240767@nixpkgs.nixlore.dev>
In-Reply-To: <93534@nixpkgs.nixlore.dev>
References: <93534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93534#issuecomment-661240767
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried reproduce this on a borrowed Mac,

For some reason, I ran into some  `No such file or directory: xcodebuild` errors, which don't occur on ofborg. I was able to migitate the by also adding some of the frameworks and `xcbuild`, but I don't feel qualified to decide on whether this is necessary or not, given it seems to not occur on ofborg. I defer to @LnL7 on that.
