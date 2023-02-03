From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/make-options-doc: replace xslt with python where possible, remove olinkdb
Date: Fri, 03 Feb 2023 19:23:38 +0000
Message-ID: <212289.c1416306509@nixpkgs.nixlore.dev>
In-Reply-To: <212289@nixpkgs.nixlore.dev>
References: <212289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212289#issuecomment-1416306509
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sandydoo somewhat inclined to write out own actually. mdformat looks like it'd make a good starting point, but nixpkgs markdown has a bunch of extensions that need to be converted or stripped in various ways. mdformat also does things we don't need (like line wrapping) and for asciidoc we'll need to do much of the indentation planning anyway, so the benefit of using an outside library may be negligible. haven't looked yet so can't say for certain
