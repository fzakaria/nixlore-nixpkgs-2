From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: 1.54.0 -> 1.55.0
Date: Fri, 10 Sep 2021 07:14:32 +0000
Message-ID: <137198.c916685728@nixpkgs.nixlore.dev>
In-Reply-To: <137198@nixpkgs.nixlore.dev>
References: <137198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137198#issuecomment-916685728
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically this is missing:
```
[0m[0m[1m[33mwarning[0m[1m:[0m curl/lib/hostip.c:73:10: fatal error: 'SystemConfiguration/SCDynamicStoreCopySpecific.h' file not found
[0m[0m[1m[33mwarning[0m[1m:[0m #include <SystemConfiguration/SCDynamicStoreCopySpecific.h>
[0m[0m[1m[33mwarning[0m[1m:[0m          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[0m[0m[1m[33mwarning[0m[1m:[0m 1 error generated.
```
