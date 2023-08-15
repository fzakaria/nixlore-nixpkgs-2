From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] glibcCross: use a libgcc built separately from gcc
Date: Tue, 15 Aug 2023 16:29:22 +0000
Message-ID: <247900.c1679258061@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900#issuecomment-1679258061
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the `arm-isa.h: No such file or directory` error on armv6l and armv5tel; https://github.com/NixOS/nixpkgs/commit/322acc798714c06c64b4ca5bc4865de269a84581 probably needs to be expanded to cover all 32-bit ARM architectures.
