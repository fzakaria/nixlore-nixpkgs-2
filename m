From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.jinja2: fix build of both python and documentation
Date: Mon, 01 May 2023 13:29:29 +0000
Message-ID: <229204.c1529712649@nixpkgs.nixlore.dev>
In-Reply-To: <229204@nixpkgs.nixlore.dev>
References: <229204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204#issuecomment-1529712649
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are they problematic if two versions are actually identical?

I am actually cool with having all documentation in separate derivations (it will make my life much easier), but I think it has UX implications for `meta.outputsToInstall` or something like that, so multi-output derivations are preferred.
