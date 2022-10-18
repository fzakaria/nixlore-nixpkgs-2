From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-{,bin-}unwrapped: 105.0.3 -> 106.0; firefox-esr-102-unwrapped: 102.3.0esr -> 102.4.0esr
Date: Tue, 18 Oct 2022 09:34:03 +0000
Message-ID: <196406.c1282107501@nixpkgs.nixlore.dev>
In-Reply-To: <196406@nixpkgs.nixlore.dev>
References: <196406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196406#issuecomment-1282107501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/build/firefox-106.0/media/ffvpx/libavutil/cpu.c:46:10: fatal error: 'sys/sysctl.h' file not found
#include <sys/sysctl.h>
         ^~~~~~~~~~~~~~
1 error generated.
make[3]: *** [/build/firefox-106.0/config/rules.mk:590: cpu.o] Error 1
make[3]: *** Waiting for unfinished jobs....
