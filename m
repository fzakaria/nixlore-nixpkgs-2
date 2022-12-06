From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bumblebee: fix build with GCC 10
Date: Tue, 06 Dec 2022 08:06:03 +0000
Message-ID: <204671.c1338932773@nixpkgs.nixlore.dev>
In-Reply-To: <204671@nixpkgs.nixlore.dev>
References: <204671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204671#issuecomment-1338932773
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used the hash that `nix-prefetch-url` provided.
I wasn't aware that `fetchpatch` normalizes the diff before computing its own checksum. (https://ryantm.github.io/nixpkgs/builders/fetchers/#fetchpatch)
In hindsight, I should have wondered why `fetchpatch` exists when there is already `fetchurl` ;)
