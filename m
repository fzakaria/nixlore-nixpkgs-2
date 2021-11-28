From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] python3Packages.sphinx: fails to build on staging
Date: Sun, 28 Nov 2021 21:08:38 +0000
Message-ID: <147547.c981152444@nixpkgs.nixlore.dev>
In-Reply-To: <147547@nixpkgs.nixlore.dev>
References: <147547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147547#issuecomment-981152444
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the extraPostFetch is needed to prevent sha256 mismatches on darwin hydra builders whose filesystems perform unicode normalization. We should try to make that test work with the renaming if possible, or maybe just skip it.
