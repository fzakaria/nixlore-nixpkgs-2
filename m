From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert beam docs to commonmark (see #104962)
Date: Thu, 26 Nov 2020 18:16:33 +0000
Message-ID: <105007.c734432882@nixpkgs.nixlore.dev>
In-Reply-To: <105007@nixpkgs.nixlore.dev>
References: <105007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105007#issuecomment-734432882
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I built the manual on this branch using `nix-build pkgs/top-level/release.nix -A manual` and then again on the parent commit and then compare the two store paths using Meld.
