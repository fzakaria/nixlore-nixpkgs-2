From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wafHook: use python3
Date: Thu, 17 Dec 2020 07:07:58 +0000
Message-ID: <104701.c747256323@nixpkgs.nixlore.dev>
In-Reply-To: <104701@nixpkgs.nixlore.dev>
References: <104701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104701#issuecomment-747256323
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now of course I could just override the wafHook specifically for talloc, but it seemed more healthy to make python3 the norm rather than the exception.

There will most likely be regressions in some packages, because the embedded waf scripts may still be python 2 only.
