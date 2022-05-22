From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Help with building qtbase for aarch64-darwin
Date: Sun, 22 May 2022 17:09:53 +0000
Message-ID: <174008.c1133936543@nixpkgs.nixlore.dev>
In-Reply-To: <174008@nixpkgs.nixlore.dev>
References: <174008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174008#issuecomment-1133936543
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has the Apple SDK been updated to the latest version? You definitely need the latest version to compile Qt 5.15 on Darwin, on any architecture.

You mean the one installed in system? If yes I'm a bit confused:
- I thought that nixpkgs shouldn't use system's SDK to make build predictable
- It seems that max supported version for Qt 5.15.3 is [11.0](https://github.com/qt/qtbase/blob/v5.15.3-lts-lgpl/mkspecs/common/macx.conf#L15)
- My system's Apple SDK version is 12.1 while max available is 12.3. Are you sure that this upgrade will fix the issue?
