From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgbrd-grabber: 7.5.1 -> 7.6.2
Date: Sun, 07 Nov 2021 22:12:09 +0000
Message-ID: <142372.c962689661@nixpkgs.nixlore.dev>
In-Reply-To: <142372@nixpkgs.nixlore.dev>
References: <142372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142372#issuecomment-962689661
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> qscintilla seems to be causing the segfault, I disabled that now.

Spoke to @bionus and they mentioned that Grabber doesn't currently include QScintilla on Linux, anyway, so this should be fine :+1:

Source: https://github.com/Bionus/imgbrd-grabber/blob/b4e40fbdbd31f3ebeff7ec557322ed21c0c2d222/src/gui/CMakeLists.txt#L9
