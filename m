From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Sat, 12 Sep 2020 20:53:16 +0000
Message-ID: <97856.c691546362@nixpkgs.nixlore.dev>
In-Reply-To: <97856@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#issuecomment-691546362
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildGoPackage has buildFlags and buildFlagsArray so buildGoModule will have different handling.

I'm not sure I understand the concern / issue, but `buildGoModule` also uses both `buildFlags` and `buildFlagsArray`. Perhaps it'd be nice to do the same thing I done for `buildGoModule`, but for `buildGoPackage` as well.
