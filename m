From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: try to fix plv8 build
Date: Wed, 18 Aug 2021 20:04:49 +0000
Message-ID: <134195.c901394346@nixpkgs.nixlore.dev>
In-Reply-To: <134195@nixpkgs.nixlore.dev>
References: <134195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134195#issuecomment-901394346
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This affects all of `haskellPackages` which haven't failed so far since they don't usually use `-Werror` for linking, but it'd be nice to solve this just to be safe.
