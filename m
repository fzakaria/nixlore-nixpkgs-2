From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Sat, 17 Sep 2022 16:49:30 +0000
Message-ID: <191357.c1250104022@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1250104022
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kwin fails to build on `aarch64-linux`:
```
kwin> /build/kwin-5.25.90/src/backends/x11/standalone/x11_standalone_platform.cpp:57:10: fatal error: span: No such file or directory
kwin>    57 | #include <span>
kwin>       |          ^~~~~~
kwin> compilation terminated.
```
Maybe other packages as well, will check.
