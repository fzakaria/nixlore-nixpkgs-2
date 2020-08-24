From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: androidenv: ability to use packages outside of android-sdk
Date: Mon, 24 Aug 2020 20:55:31 +0000
Message-ID: <96205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96205
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a need to use e.g. cmake, outside of android-sdk, at least setting `cmake.dir` in `local.properties`, which is required to package some android apps.

Currently I have to use this one-time-hack `printf "cmake.dir = ${sdk.androidsdk}/libexec/android-sdk/cmake/3.10.2.4988404\n" >> local.properties`.

Can this currently be archived, is it a bug, or is there a better way?

Ping @numinit @jakubgs  and anyone else that knows about androidenv.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96205
