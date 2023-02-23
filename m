From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mandoc: change OSNAME to Nixpkgs to match groff
Date: Thu, 23 Feb 2023 12:46:46 +0000
Message-ID: <217705.c1441712412@nixpkgs.nixlore.dev>
In-Reply-To: <217705@nixpkgs.nixlore.dev>
References: <217705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217705#issuecomment-1441712412
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae I was contemplating making a `mandoc-nixos`, `man-db-nixos` attribute that is used in the respective NixOS modules, so that the entry at the bottom makes sense – could also be nice for generating the HTML pages at some point for the website/manual.

In general, I do feel that if `nixos-install(8)` was included in OpenBSD, the thing at the bottom should probably read OpenBSD for better or worse as it's the “normal” way of doing things.
