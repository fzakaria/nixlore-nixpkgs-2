From: "geier" <geier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lfs: 2.2.0 -> 2.3.0
Date: Mon, 28 Feb 2022 23:19:02 +0000
Message-ID: <162124.c1054802113@nixpkgs.nixlore.dev>
In-Reply-To: <162124@nixpkgs.nixlore.dev>
References: <162124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162124#issuecomment-1054802113
X-GitHub-Login: geier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/Canop/lfs/issues/24 and https://github.com/Canop/lfs/issues/27 (linked above) , lfs is only supporting linux. Perhaps a `platforms = platforms.linux;` is in order?
