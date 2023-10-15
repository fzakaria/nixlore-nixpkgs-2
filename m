From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curl: fix infinite recursion in staging-next
Date: Sun, 15 Oct 2023 11:18:39 +0000
Message-ID: <260963.c1763358023@nixpkgs.nixlore.dev>
In-Reply-To: <260963@nixpkgs.nixlore.dev>
References: <260963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260963#issuecomment-1763358023
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a thing not changed in this PR, but I find it confusing that the `fetchurlBoot` defined in `pkgs/stdenv/darwin/default.nix` is actually an almost-normal fetchurl, not like on linux where it's mostly built-in from nix.
