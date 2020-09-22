From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use gold linker to speedup build
Date: Tue, 22 Sep 2020 00:58:30 +0000
Message-ID: <98331.c696457956@nixpkgs.nixlore.dev>
In-Reply-To: <98331@nixpkgs.nixlore.dev>
References: <98331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98331#issuecomment-696457956
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO what matters most is runtime performance of firefox. Which is why I've been trying to get around to implementing what https://github.com/NixOS/nixpkgs/issues/76484#issuecomment-673231152 describes.

That would switch the linker to `lld`, because it builds with `clang`.
