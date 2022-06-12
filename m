From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: Add support for butteraugli and vmaf tunes
Date: Sun, 12 Jun 2022 06:35:07 +0000
Message-ID: <159461.c1153084275@nixpkgs.nixlore.dev>
In-Reply-To: <159461@nixpkgs.nixlore.dev>
References: <159461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159461#issuecomment-1153084275
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's because `libaom.dev` is missing `libvmaf.dev` reference in it's pkgconfig files.
