From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation: uncurry makeScopeWithSplicing
Date: Fri, 28 Jul 2023 14:03:32 +0000
Message-ID: <245824.rc1277585370@nixpkgs.nixlore.dev>
In-Reply-To: <245824.rc1277581801@nixpkgs.nixlore.dev>
References: <245824@nixpkgs.nixlore.dev> <245824.rc1277581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245824#discussion_r1277585370
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix

functionArgs won't work on pkgs.makeScopeWithSplicing though
