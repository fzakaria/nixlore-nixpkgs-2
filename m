From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtool: init at 0.12.0
Date: Sun, 14 May 2023 09:45:56 +0000
Message-ID: <226460.c1546857705@nixpkgs.nixlore.dev>
In-Reply-To: <226460@nixpkgs.nixlore.dev>
References: <226460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226460#issuecomment-1546857705
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm I don't understand
when I build it in `pkgs/tools/misc/dtool`
with `nix-build -K -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'`  it works

but when building it with `nix-build -A dtool` it does not 🤔
