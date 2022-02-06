From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix MTP support on KDE Plasma and Dolphin
Date: Sun, 06 Feb 2022 12:56:57 +0000
Message-ID: <155405.c1030827408@nixpkgs.nixlore.dev>
In-Reply-To: <155405@nixpkgs.nixlore.dev>
References: <155405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155405#issuecomment-1030827408
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cirno-999 I believe the issue you are experiencing is not related to mtp but with kdeconnect (as suggested by your screenshot). More specifically, I believe it is [this](https://bugs.kde.org/show_bug.cgi?id=443155) issue.

Currently, i am on nixos-unstable (945ec499041db73043f745fad3b2a3a01e826081 ~1 week old) and kde connect works. However, previously (I dont remember when), i was getting a similar issue.

From the previously linked bug report, I believe the issue is to do with a desync between the kdeconnect on your phone and ssh used by the computer
