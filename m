From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: import sphinx and sympy update patches, update pari 2.13 patch
Date: Thu, 01 Jul 2021 19:06:31 +0000
Message-ID: <128831.c872483787@nixpkgs.nixlore.dev>
In-Reply-To: <128831@nixpkgs.nixlore.dev>
References: <128831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128831#issuecomment-872483787
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `trace.py` error is a very old intermittent bug: https://groups.google.com/g/sage-release/search?q=%22trace.py%22. Presumably this was fixed in https://trac.sagemath.org/ticket/21258 but the bug just got rarer and they weren't sure that disabling garbage collection helped. There's some chance this is related to a readline update (https://trac.sagemath.org/ticket/31063) but let's try this again to be sure.

@ofBorg build sage
