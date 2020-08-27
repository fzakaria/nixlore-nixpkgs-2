From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wxGTK*: Remove abandoned dependencies
Date: Thu, 27 Aug 2020 16:49:25 +0000
Message-ID: <96120.c682066770@nixpkgs.nixlore.dev>
In-Reply-To: <96120@nixpkgs.nixlore.dev>
References: <96120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96120#issuecomment-682066770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least 28 builds fine.

From the error message, it sounds like it revealed an underspecified dependency that was previously masked by propagation:
```
./vidxanm.cpp:23:10: fatal error: X11/Intrinsic.h: No such file or directory
   23 | #include <X11/Intrinsic.h>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
```
Did not have time to look into it yet, though.

**Edit:** Looks like it does not affect the build.
