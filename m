From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup-hooks/strip: print strip stderr if command fails
Date: Sun, 23 Jul 2023 11:54:35 +0000
Message-ID: <244400.c1646820616@nixpkgs.nixlore.dev>
In-Reply-To: <244400@nixpkgs.nixlore.dev>
References: <244400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244400#issuecomment-1646820616
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  RANLIB = "${stdenv.cc.bintools.targetPrefix or ""}ranlib";

Seems to work! The `darwin.xnu` installed successfully. Will take some time for `stdenv` to complete, but look healthy so far.
