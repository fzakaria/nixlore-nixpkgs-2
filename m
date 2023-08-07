From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs creates native-lisp directories unconditionally
Date: Mon, 07 Aug 2023 22:57:22 +0000
Message-ID: <247804.c1668678372@nixpkgs.nixlore.dev>
In-Reply-To: <247804@nixpkgs.nixlore.dev>
References: <247804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247804#issuecomment-1668678372
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally, NIX_PROFILES would only include paths that exist in the first
place, but this is not the case. https://github.com/NixOS/nixpkgs/pull/241518 also seems related.

This isn't really possible with the current handling of NIX_PROFILES see this comment: https://github.com/NixOS/nixpkgs/pull/241518#issuecomment-1641782032
