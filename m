From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MTP not working
Date: Fri, 12 Aug 2022 00:16:18 +0000
Message-ID: <186158.c1212610758@nixpkgs.nixlore.dev>
In-Reply-To: <186158@nixpkgs.nixlore.dev>
References: <186158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186158#issuecomment-1212610758
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobiasBora I made a test https://github.com/NixOS/nixpkgs/pull/153470 which proves that MTP is working with libmtp and two implementations
1. JMTPFS
2. gvfs

It doesn't seem to be working properly with kmtpd5, which is the implementation you're using. This test does not prove anything for KDE, because I was unable to figure out how it works in order to test it. Someone could add to the test I made, which would show future regressions in kmtpd5.
