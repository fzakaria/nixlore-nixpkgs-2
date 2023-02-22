From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: allow mostly-static builds targeting Darwin
Date: Wed, 22 Feb 2023 19:40:12 +0000
Message-ID: <214611.c1440694233@nixpkgs.nixlore.dev>
In-Reply-To: <214611@nixpkgs.nixlore.dev>
References: <214611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214611#issuecomment-1440694233
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.cc` needs to be patched to link against our static `libcxx` and `libcxxabi`... but I can't figure out how to do that without causing an infinite recursion.
