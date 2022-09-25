From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Move user-defined -idirafter to the end of args
Date: Sun, 25 Sep 2022 21:40:45 +0000
Message-ID: <191903.c1257285263@nixpkgs.nixlore.dev>
In-Reply-To: <191903@nixpkgs.nixlore.dev>
References: <191903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191903#issuecomment-1257285263
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is supposed to allow a user to break our "soft compiler sandbox" using -idirafter, right?

No, it just copy behaviour of default clang/gcc. Details here: https://github.com/NixOS/nixpkgs/issues/190005, TLDR: user-defined `-idirafter` should go _after_ libc's include paths.
