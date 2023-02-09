From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.opcache: fix test environment for darwin
Date: Thu, 09 Feb 2023 22:18:52 +0000
Message-ID: <215004.r1292107041@nixpkgs.nixlore.dev>
In-Reply-To: <215004@nixpkgs.nixlore.dev>
References: <215004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215004#pullrequestreview-1292107041
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think this does anything. The attribute is only removed for non-darwin platforms:

https://github.com/NixOS/nixpkgs/blob/2b013e9bc2a74fc63ff6714485b4a4325be59c00/pkgs/stdenv/generic/make-derivation.nix#L433

Any success is likely random.
