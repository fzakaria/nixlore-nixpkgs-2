From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Imlib2: Add JPEGXL and Postscript support, make webp support optional
Date: Sat, 13 Aug 2022 20:55:44 +0000
Message-ID: <186492.c1214221426@nixpkgs.nixlore.dev>
In-Reply-To: <186492@nixpkgs.nixlore.dev>
References: <186492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186492#issuecomment-1214221426
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend making these optional in the same way we did with svg and heif support, even if we default it to `true`. Would probably be worth doing this for webp too, assuming there's a `--enable-` flag for each.
