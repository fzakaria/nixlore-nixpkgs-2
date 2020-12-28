From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydron: unstable-2019-02-17 -> 3.0.4
Date: Mon, 28 Dec 2020 17:14:07 +0000
Message-ID: <107810.c751792701@nixpkgs.nixlore.dev>
In-Reply-To: <107810@nixpkgs.nixlore.dev>
References: <107810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107810#issuecomment-751792701
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quicktemplate and statik looks ok, but hydron has problems

hydron case:
# github.com/chai2010/webp
vendor/github.com/chai2010/webp/capi.go:24:10: fatal error: webp.h: No such file or directory
   24 | #include "webp.h"
      |          ^~~~~~~~
compilation terminated.

and I am not sure why this happens with modules and not packages
