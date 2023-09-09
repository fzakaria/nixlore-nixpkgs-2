From: "IGJoshua" <IGJoshua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dungeondraft: init at 1.1.0.6
Date: Sat, 09 Sep 2023 15:39:42 +0000
Message-ID: <253034.c1712539470@nixpkgs.nixlore.dev>
In-Reply-To: <253034@nixpkgs.nixlore.dev>
References: <253034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253034#issuecomment-1712539470
X-GitHub-Login: IGJoshua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it can't find udev even though I did the patchelf to try and give it access to that, nor does it find pulseaudio despite the same treatment, and that results in one way or another with it being unable to open or save files.
It's definitely not ready for use till I work out those issues, although I've already tried several things (like adding those two libraries to the patchelf of both the bundled so's).
