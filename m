From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: support NIXPKGS_ALLOW_NONSOURCE=0
Date: Mon, 13 Jun 2022 18:47:32 +0000
Message-ID: <177549.c1154260555@nixpkgs.nixlore.dev>
In-Reply-To: <177549@nixpkgs.nixlore.dev>
References: <177549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177549#issuecomment-1154260555
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch.

The only odd thing about this would be that setting it to an arbitrary value would mean `false`, which is not _really_ the normal convention in unix. Would it make a bit more sense to invert it and compare it with `[ "" "0" ]` ?
