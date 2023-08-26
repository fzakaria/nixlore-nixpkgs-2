From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: add fortify flags after invocation args, not before
Date: Sat, 26 Aug 2023 22:20:01 +0000
Message-ID: <246244.c1694512273@nixpkgs.nixlore.dev>
In-Reply-To: <246244@nixpkgs.nixlore.dev>
References: <246244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246244#issuecomment-1694512273
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I did not provide the complete information.
I also already found the fix for the `__builtin_va_arg_pack` error, which was simply updating the fortify-headers to the latest alpine patch version.
I'm now bisecting to find the source of the `moz_xcalloc` errors (they are new (in the last two staging cycles)).
