From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add powerpc64le bootstrap-files
Date: Tue, 12 Apr 2022 13:33:49 +0000
Message-ID: <168199.c1096735817@nixpkgs.nixlore.dev>
In-Reply-To: <168199@nixpkgs.nixlore.dev>
References: <168199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168199#issuecomment-1096735817
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

I wonder what causes the eval failure without this? Extending the package-in-question's `meta.platforms` would probably be prudent.
