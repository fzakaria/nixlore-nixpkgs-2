From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for cross compiling to ESP MCUs
Date: Wed, 17 Nov 2021 10:27:20 +0000
Message-ID: <144452.c971441370@nixpkgs.nixlore.dev>
In-Reply-To: <144452@nixpkgs.nixlore.dev>
References: <144452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144452#issuecomment-971441370
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(added jobs to release-cross)

@GrahamcOfBorg build pkgsCross.esp8266.stdenv.cc.libc
@GrahamcOfBorg build pkgsCross.esp32.stdenv.cc.libc
@GrahamcOfBorg build pkgsCross.esp32s2.stdenv.cc.libc
