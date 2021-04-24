From: "bgrieder" <bgrieder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE in glibc-2.30
Date: Sat, 24 Apr 2021 08:09:24 +0000
Message-ID: <117388.c826055169@nixpkgs.nixlore.dev>
In-Reply-To: <117388@nixpkgs.nixlore.dev>
References: <117388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117388#issuecomment-826055169
X-GitHub-Login: bgrieder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All I did was to clean all build caches I could find, to force a complete re-compilation based on the dependency trees and thus make sure the correct version of GLIBC is picked up. 

I suspect this what your stacktrace is also suggesting to do:  "Reinstalling the application may fix this problem."
