From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turtlevcs: init at 0.6
Date: Thu, 02 Nov 2023 21:27:14 +0000
Message-ID: <257062.r1711266824@nixpkgs.nixlore.dev>
In-Reply-To: <257062@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062#pullrequestreview-1711266824
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Is there a reason you choose the by name category? A similar program (gitkraken) is in `pkgs/applications/version-management/` so this might be better suited there as well?
Additionally,  I think you should also put a call to the program in `pkgs/top-level/all-packages.nix`.
After this it would also be much easier for me to test the PR
