From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.mkDerivation: run dos2unix on revised cabal files
Date: Sun, 27 Oct 2024 11:13:01 +0000
Message-ID: <206840.c2439971191@nixpkgs.nixlore.dev>
In-Reply-To: <206840@nixpkgs.nixlore.dev>
References: <206840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206840#issuecomment-2439971191
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `patch --binary` is also an option: #279248

The problem for `patch` is that the revised files have an inconsistent mix of Unix and DOS style line endings. No combination of flags to `patch` solve the issue. Details: https://github.com/NixOS/nixpkgs/pull/279248#issuecomment-2439970779.
