From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.10.1
Date: Fri, 21 Oct 2022 18:24:49 +0000
Message-ID: <190730.c1287301244@nixpkgs.nixlore.dev>
In-Reply-To: <190730@nixpkgs.nixlore.dev>
References: <190730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190730#issuecomment-1287301244
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://logs.nix.ci/?key=nixos/nixpkgs.190730&attempt_id=11e3b515-f7b3-44f4-9bde-3257c37ddb7f
```
Run-time dependency fftw3 found: YES 3.3.10
Run-time dependency fftw3_threads found: NO (tried pkgconfig and cmake)
Run-time dependency fftw3f_threads found: NO (tried pkgconfig and cmake)
meson.build:969:6: ERROR: C shared library 'fftw3_threads' not found
A full log can be found at /build/source/build/meson-logs/meson-log.txt
error: builder for '/nix/store/6kh0r20x9piyl46lhzd3b8rfdd9hh62r-zrythm-1.0.0-beta.3.9.1.drv' failed with exit code 1;
```

the manually hardwired fftw3 turned into a fatal error, this must be fixed properly, but idk how...
@magnetophon do you have any idea where this problem originally came from?
