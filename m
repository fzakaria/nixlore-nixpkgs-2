From: "CelineWuest" <CelineWuest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: man-pages (options-docbook tag mismatch)
Date: Fri, 11 Aug 2023 16:12:14 +0000
Message-ID: <245772.c1675034089@nixpkgs.nixlore.dev>
In-Reply-To: <245772@nixpkgs.nixlore.dev>
References: <245772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245772#issuecomment-1675034089
X-GitHub-Login: CelineWuest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same annoying issue.
Found a workaround by adding the following line to home-manager:
```
manual.manpages.enable = false;
```
