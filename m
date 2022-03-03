From: "mogenson" <mogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dart: Add support for aarch64-darwin
Date: Thu, 03 Mar 2022 00:34:09 +0000
Message-ID: <161093.c1057541931@nixpkgs.nixlore.dev>
In-Reply-To: <161093@nixpkgs.nixlore.dev>
References: <161093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161093#issuecomment-1057541931
X-GitHub-Login: mogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified build on M1 Macbook Air.

```
❯ which dart
/nix/store/ddq1hgj1dzdm5jxwkzwqf9nzsr6bsr01-dart-2.15.1/bin/dart

❯ dart --version
Dart SDK version: 2.15.1 (stable) (Tue Dec 14 13:32:21 2021 +0100) on "macos_arm64"

❯ file /nix/store/ddq1hgj1dzdm5jxwkzwqf9nzsr6bsr01-dart-2.15.1/bin/dart
/nix/store/ddq1hgj1dzdm5jxwkzwqf9nzsr6bsr01-dart-2.15.1/bin/dart: Mach-O 64-bit executable arm64
```
