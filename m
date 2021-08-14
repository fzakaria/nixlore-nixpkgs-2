From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.53.1 -> 1.54.0
Date: Sat, 14 Aug 2021 11:01:51 +0000
Message-ID: <132031.c898879717@nixpkgs.nixlore.dev>
In-Reply-To: <132031@nixpkgs.nixlore.dev>
References: <132031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132031#issuecomment-898879717
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected and found that it is in fact the source of the cargo-c breakage. This breaks a huge number of packages, basically anything graphical or that deals with fonts. We should probably revert until we can fix cargo-c.
