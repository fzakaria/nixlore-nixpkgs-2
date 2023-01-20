From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Fri, 20 Jan 2023 11:39:27 +0000
Message-ID: <149692.c1398261724@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1398261724
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed that GHC doesn't use llvmPackages supplied to provide clang, but it uses whatever stdenv provides. That's why it's using clang_11 in these builds.
