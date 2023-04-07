From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howard-hinnant-date: fix pkg-config variable substitutions
Date: Fri, 07 Apr 2023 22:59:05 +0000
Message-ID: <225084.r1376654885@nixpkgs.nixlore.dev>
In-Reply-To: <225084@nixpkgs.nixlore.dev>
References: <225084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225084#pullrequestreview-1376654885
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The pkg-config file now LGTM. Thanks for the fix!

```console
$ pkg-config --cflags --libs /nix/store/j7vvfnhq1cxw0v0p55xr9m25a1l0890q-howard-hinnant-date-3.0.1-dev/lib/pkgconfig/date.pc ">= 3.0.0"
-DUSE_OS_TZDB=1 -DONLY_C_LOCALE=0 -I/nix/store/j7vvfnhq1cxw0v0p55xr9m25a1l0890q-howard-hinnant-date-3.0.1-dev/include -L/nix/store/dc6f6p6b2mrwhy4rp756w407lcd3ix4n-howard-hinnant-date-3.0.1/lib -ldate-tz
```

Reviewed-by: panicgh <panicgh@users.noreply.github.com>
