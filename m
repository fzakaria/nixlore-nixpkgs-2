From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Thu, 14 Sep 2023 16:48:50 +0000
Message-ID: <254798.c1719801066@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1719801066
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same method as mentioned by Lily, found:

- android-studio
- discord
- idea-community
- vial (via `libqwebp.so`)
- joplin
- jetbrains-jdk-jcef (via `libcef.so`)
- qtimageformats (via `libqwebp.so`)
