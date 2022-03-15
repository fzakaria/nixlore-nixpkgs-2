From: "maxice8" <maxice8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Tue, 15 Mar 2022 16:00:39 +0000
Message-ID: <163248.c1068160218@nixpkgs.nixlore.dev>
In-Reply-To: <163248@nixpkgs.nixlore.dev>
References: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248#issuecomment-1068160218
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm somehow it doesn't work for me, I only get exit code `127` :(

That is weird, `127` is code for `command not found`, maybe it can't find `apk` ? (I have `apk-tools` in my environment)

do you mind running it with `sh -x` instead so we can see where it went wrong ?
