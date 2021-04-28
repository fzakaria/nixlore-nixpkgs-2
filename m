From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix make disk image automatic size
Date: Wed, 28 Apr 2021 23:46:13 +0000
Message-ID: <120489.c828850650@nixpkgs.nixlore.dev>
In-Reply-To: <120489@nixpkgs.nixlore.dev>
References: <120489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120489#issuecomment-828850650
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of you might know... [one image job](https://hydra.nixos.org/build/142244712) now started blocking `nixos-unstable` channel due to producing a too large output (slightly over the 2 GiB limit).
