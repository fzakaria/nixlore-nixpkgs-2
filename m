From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 6.4.3.2 -> 7.0.0.3
Date: Thu, 27 Aug 2020 20:50:21 +0000
Message-ID: <96474.c682183903@nixpkgs.nixlore.dev>
In-Reply-To: <96474@nixpkgs.nixlore.dev>
References: <96474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96474#issuecomment-682183903
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently building. I've seen some warnings pass by like these:

`cc1: warning: command line option '-fno-visibility-inlines-hidden' is valid for C++/ObjC++ but not for C`

Doesn't really matter because it's just a warning, but I was wondering if there's an override in nixpkgs for CXXFLAGS instead of all CFLAGS?

I'll go to sleep now and give an update on how it works when I wake up :) (and have some time).
