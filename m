From: "johnjameswhitman" <johnjameswhitman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Fri, 03 Jun 2022 14:42:14 +0000
Message-ID: <172376.c1146035051@nixpkgs.nixlore.dev>
In-Reply-To: <172376@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#issuecomment-1146035051
X-GitHub-Login: johnjameswhitman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll be away from my macbook until Wednesday next week but can take a look when I'm back.

FWIW, it seems like `xcrun` is probably some xcode utility that's not on the path in the build environment. I bet at least some other darwin-buildable packages need it, and wonder how they either get it on the path or patch/substitute the full path into the package's build scripts. Darwin-builds are newer territory to me, so will probably fumble around a bit to find a workable solution.
