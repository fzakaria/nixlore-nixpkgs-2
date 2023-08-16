From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gdal: introduce a gdalMinimal variant with a smaller closure size
Date: Wed, 16 Aug 2023 08:17:37 +0000
Message-ID: <249220.c1680167714@nixpkgs.nixlore.dev>
In-Reply-To: <249220@nixpkgs.nixlore.dev>
References: <249220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249220#issuecomment-1680167714
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice work, thanks.

Now I am really curious though why there is a cycle with `python3`. Getting rid of that one by having it only in `bin` would be a big win as well.
