From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: treewide rewrite of `data/fonts` to use stdenvNoCC
Date: Wed, 18 Jan 2023 18:38:13 +0000
Message-ID: <211429.c1387544541@nixpkgs.nixlore.dev>
In-Reply-To: <211429@nixpkgs.nixlore.dev>
References: <211429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211429#issuecomment-1387544541
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also wonder if a conversion from `fetchzip` to `fetchurl` is preferable for tarballs, since the latter does not introduce `unzip` as an extra dependency.
