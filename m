From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ungoogle-chromium's sandbox fails to build
Date: Sat, 22 May 2021 09:41:17 +0000
Message-ID: <123995.c846382954@nixpkgs.nixlore.dev>
In-Reply-To: <123995@nixpkgs.nixlore.dev>
References: <123995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123995#issuecomment-846382954
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that build failure reproducible? Previous `ungoogled-chromium-90.0.4430.212` builds where fine so this isn't due to an `ungoogled-chromium` change/update and `stdenv-linux/setup: line 1325: 45938 Killed                  ninja -C "out/Release" -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES "chrome"` sounds to me like the build process was simply killed by the OS (maybe `wendy` went OOM?).
