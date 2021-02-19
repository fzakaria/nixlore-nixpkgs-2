From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Fri, 19 Feb 2021 00:02:23 +0000
Message-ID: <112928.c781715346@nixpkgs.nixlore.dev>
In-Reply-To: <112928@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#issuecomment-781715346
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns as far as I can tell gcc stores those profile data in `.gcda` files

here is an example of such a file (hexdumped):
https://gist.github.com/baloo/8e9285bfdf06ea34687f3c0e59cf9130

I don't believe those are meant to be human readable.
A single build of gcc produces 41MiB of such files.
