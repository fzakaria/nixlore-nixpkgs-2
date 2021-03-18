From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdtools: fix missing gcc -> $CC replacement
Date: Thu, 18 Mar 2021 19:54:38 +0000
Message-ID: <116774.r615817819@nixpkgs.nixlore.dev>
In-Reply-To: <116774@nixpkgs.nixlore.dev>
References: <116774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116774#pullrequestreview-615817819
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, `nix-build -E 'with (import ./. {}); fdtools.override { inherit (llvmPackages_latest) stdenv; }'` now works as expected.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
