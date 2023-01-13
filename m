From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourage/prohibit inheriting from package sets in callPackage
Date: Fri, 13 Jan 2023 03:57:34 +0000
Message-ID: <204303.c1381285057@nixpkgs.nixlore.dev>
In-Reply-To: <204303@nixpkgs.nixlore.dev>
References: <204303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1381285057
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To me this looks more like a deficiency in the way cross-compilation has been implemented (splicing). Is there really no alternative that would work with inheriting attributes? Because what you say should be discouraged/prohibited seems pretty useful.

In all-packages where `with pkgs` is used something like https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1336269127 would fix it there

Everywhere else we just need to use callPackage like we already are (or should be)
