From: "maxice8" <maxice8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuild: 3.7.0 -> 3.9.0
Date: Sat, 19 Mar 2022 00:22:08 +0000
Message-ID: <163248.c1072901464@nixpkgs.nixlore.dev>
In-Reply-To: <163248@nixpkgs.nixlore.dev>
References: <163248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163248#issuecomment-1072901464
X-GitHub-Login: maxice8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very messy:

Many of the scripts (shell, perl, ruby) call into binaries from `apk-tools` and many of them also call into eachother (many call into `abuild` but some also call into `abuild-tar`, etc)
