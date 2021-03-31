From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Wed, 31 Mar 2021 23:49:37 +0000
Message-ID: <117116.c811537091@nixpkgs.nixlore.dev>
In-Reply-To: <117116@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#issuecomment-811537091
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested:

```
$ flutter creater new_project
Your application code is in new_project/lib/main.dart.

$ flutter build web
Compiling lib/main.dart for the Web...                             18.6s

$ flutter run
Unable to run "adb", check your Android SDK installation and ANDROID_SDK_ROOT environment variable:
/nix/store/divwb1bx12x84nps3iak4izd0w37569v-platform-tools-29.0.6/libexec/android-sdk/platform-tools/adb

$ flutter build apk
/nix/store/0w6dqz95lgdwgnp24cc95m184g7yhgka-openjdk-11.0.9+11/lib/openjdk/bin/java: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
Running Gradle task 'assembleRelease'...
Running Gradle task 'assembleRelease'... Done                       71ms
Gradle task assembleRelease failed with exit code 127
```

Hover also seems broken, but maybe we could merge this and fix it later?
