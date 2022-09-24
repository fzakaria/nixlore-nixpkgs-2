From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: reintroduce limiting by system load
Date: Sat, 24 Sep 2022 18:20:56 +0000
Message-ID: <192799.c1257036356@nixpkgs.nixlore.dev>
In-Reply-To: <192799@nixpkgs.nixlore.dev>
References: <192799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192799#issuecomment-1257036356
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, adding a similar config to `nix` to populate NIX_LOAD_LIMIT [could be done](https://github.com/NixOS/nix/pull/6855) later, if this route gets consensus (in nixpkgs first).  Now it doesn't take so much time for `nix` changes to get into the default version in nixpkgs.
