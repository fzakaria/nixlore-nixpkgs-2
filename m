From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avrlibc: build faster, make attiny devices work
Date: Sat, 11 Mar 2023 19:30:07 +0000
Message-ID: <220442.rc1133137454@nixpkgs.nixlore.dev>
In-Reply-To: <220442@nixpkgs.nixlore.dev>
References: <220442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220442#discussion_r1133137454
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/avr/libc/setup-hook.sh b/pkgs/development/misc/avr/libc/setup-hook.sh
> @@ -0,0 +1 @@
> +export NIX_CFLAGS_COMPILE_avr=-B@out@/avr/lib

Is it safe to *set* the value (as opposed to append/prepend)?
