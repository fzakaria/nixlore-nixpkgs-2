From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave-kernel: fix broken logo path and modernize meta
Date: Fri, 28 Jul 2023 09:43:29 +0000
Message-ID: <245339.c1655392668@nixpkgs.nixlore.dev>
In-Reply-To: <245339@nixpkgs.nixlore.dev>
References: <245339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245339#issuecomment-1655392668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

He is at least partly wrong about it. nil, probably the best lsp right now, can handle with lib properly in some cases already and I only expect it to become better over time. There is currently no tool I know which falls apart when with lib is used and honestly it would probably be pretty weak if it couldn't handle this.

The problems with ``with`` only starts to become a problem when you layer multiple with on the same level with similar package sets. So something like ``with pkgs; with qtPackages; with plasma5Packages;`` is definitely to be removed.
