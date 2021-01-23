From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: 0.9.4 -> 0.10.0
Date: Sat, 23 Jan 2021 15:25:26 +0000
Message-ID: <109532.c766095759@nixpkgs.nixlore.dev>
In-Reply-To: <109532@nixpkgs.nixlore.dev>
References: <109532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109532#issuecomment-766095759
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this breaks python3Packages.transformers. Presumably because of overly restrictive pinning, but as maintainer you probably know better.

Indeed, transformers pins tokenizers to a specific version. We do relax the bounds in transformers, but it was too specific. Now also fixed as part of #109505 . Thanks!
