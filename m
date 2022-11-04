From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice fails to build on nixos-unstable
Date: Fri, 04 Nov 2022 00:08:08 +0000
Message-ID: <199314.c1302809800@nixpkgs.nixlore.dev>
In-Reply-To: <199314@nixpkgs.nixlore.dev>
References: <199314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199314#issuecomment-1302809800
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will note that poppler [explicitly](https://github.com/freedesktop/poppler#stable-and-unstable-apis) makes no promises about the stability of that function:

> **UNSTABLE, INTERNAL C++ API** to operate directly on Poppler's internal representation of PDF files. *If you use this API, you are on your own.* This API may change at any time, even among minor versions of Poppler!

So if LibreOffice relies on this internal API that's something to look out for.
