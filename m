From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Thu, 09 Sep 2021 08:48:07 +0000
Message-ID: <134463.c915889330@nixpkgs.nixlore.dev>
In-Reply-To: <134463@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#issuecomment-915889330
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should seriously consider simplifying the problem away. https://github.com/NixOS/nixpkgs/issues/136903#issuecomment-915883835
I have no confidence that we can use a redundant layer of overriding correctly.
tl;dr: we can remove the fixpoint we don't need by improving the one we do need, making`overrideAttrs` more powerful.
