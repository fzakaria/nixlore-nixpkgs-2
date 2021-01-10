From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mindustry: build Arc from source
Date: Sun, 10 Jan 2021 03:33:53 +0000
Message-ID: <108274.c757408157@nixpkgs.nixlore.dev>
In-Reply-To: <108274@nixpkgs.nixlore.dev>
References: <108274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108274#issuecomment-757408157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially: libsdl-arc64.so can be built, but libarcarm64.so, which is also used for sprite packing at build-time, is still missing. On x86_64-linux this is blob is downloaded from maven. All of these binary downloads that are not easily packagable all the way down are so ugly I can't even, but this is a generic Java problem.
I'm also wondering how this affects non-linux platforms, but it's difficult for me to test this.
