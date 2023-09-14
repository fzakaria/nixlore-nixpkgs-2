From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Thu, 14 Sep 2023 16:44:41 +0000
Message-ID: <254798.c1719795560@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1719795560
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additional packages which have a vendored libwebp that I found on my system via the `grep` that @delroth posted in Matrix:
* slack
* obs-studio (via `libcef.so`)
* openutau (via embedded `libSkiaSharp.so`, also oops this package is mine 🙈)
