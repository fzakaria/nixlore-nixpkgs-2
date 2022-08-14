From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Sun, 14 Aug 2022 10:07:25 +0000
Message-ID: <186492.c1214325710@nixpkgs.nixlore.dev>
In-Reply-To: <186492@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#issuecomment-1214325710
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm.. my only concern actually is how much it increases imlib2's closure size. It effectively doubles it. On linux x86_64 it goes from 286.1M -> 501.7M, on macos x86_64 87.7M -> 179.3M.

Should we default those flags to `false`? Those image formats are still rather rare.
