From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.hypothesis: move documentation to passthru to reduce dependencies
Date: Thu, 25 May 2023 19:45:24 +0000
Message-ID: <233447.c1563421893@nixpkgs.nixlore.dev>
In-Reply-To: <233447@nixpkgs.nixlore.dev>
References: <233447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233447#issuecomment-1563421893
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are talking about closure size. I was talking about *build* closure size. As far as I can tell, it is considered okay to use pandoc to convert markdown, although it means ghc and llvm.

Anyway, this is not important. Documentation via pass-thru is definitely more elegant.
