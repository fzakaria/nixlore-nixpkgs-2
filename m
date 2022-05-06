From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeBinaryWrapper: add -Wno-overlength-strings
Date: Fri, 06 May 2022 13:53:27 +0000
Message-ID: <171819.c1119647854@nixpkgs.nixlore.dev>
In-Reply-To: <171819@nixpkgs.nixlore.dev>
References: <171819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171819#issuecomment-1119647854
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know, was https://github.com/NixOS/nixpkgs/pull/171726 confirmed to fix an issue? If it did, it should probably be left alone since `NIX_CFLAGS_COMPILE` is not [supposed](https://github.com/NixOS/nixpkgs/pull/164163/commits/f8cc8ff5755528d9a73671481ba3d6fb00f4e8d5) to interfere with the wrapper.
