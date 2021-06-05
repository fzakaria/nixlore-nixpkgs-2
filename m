From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get `adb` and `fastboot` builds from source (via robotnix)
Date: Sat, 05 Jun 2021 09:39:10 +0000
Message-ID: <101425.c855213458@nixpkgs.nixlore.dev>
In-Reply-To: <101425@nixpkgs.nixlore.dev>
References: <101425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101425#issuecomment-855213458
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot about this issue. Since #124992 we have an `android-tools` package that should satisfy both 1. (AArch64 support) and 2. (built from source).

We can leave this issue open if we want a Robotnix build as well (which is a really awesome project! Thanks @danielfullmer) but at least we now have a viable alternative to the pre-built binaries from Google :)
