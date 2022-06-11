From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchzip: force UTF-8 compatible locale to unpack non-ASCII symbols
Date: Sat, 11 Jun 2022 13:17:43 +0000
Message-ID: <176253.c1152926848@nixpkgs.nixlore.dev>
In-Reply-To: <176253@nixpkgs.nixlore.dev>
References: <176253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176253#issuecomment-1152926848
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, that's like a discussion for another topic.  For users it's mostly the NixOS `supportedLocales` option what's important.  That one is fed into this parameter, though (a bit surprisingly to me) it defaults to all locales, too.  Either way, I believe that's the main step to address.

EDIT: I think some people have argued for basics (perhaps `C.UTF-8`) getting compiled into the `glibc` package itself, though I'm not sure how hard that is technically.
