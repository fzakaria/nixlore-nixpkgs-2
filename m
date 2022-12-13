From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 19:44:51 +0000
Message-ID: <205190.c1349597729@nixpkgs.nixlore.dev>
In-Reply-To: <205190@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1349597729
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra In addition to @fricklerhandwerk's [good reply](https://github.com/NixOS/nixpkgs/pull/205190#issuecomment-1348240469), I want to point out that you're giving mixed signals: You suggested implementing it into the language itself first (has to be very stable, can't be deprecated easily), or alternatively to use a third-party repo (can be very experimental and removed without problems). Nixpkgs is a middle ground, requiring things to be reasonably stable, but they can also be deprecated fairly easily again.
