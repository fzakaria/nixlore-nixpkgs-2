From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Sat, 13 Aug 2022 23:06:48 +0000
Message-ID: <186492.c1214243694@nixpkgs.nixlore.dev>
In-Reply-To: <186492@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#issuecomment-1214243694
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm.. my only concern actually is how much it increases imlib2's closure size. It effectively doubles it. On linux x86_64 it goes from 286.1M -> 501.7M, on macos x86_64 87.7M -> 179.3M.
