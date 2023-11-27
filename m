From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Check if `libpng = libpng12` overrides in all-packages.nix are still necessary
Date: Mon, 27 Nov 2023 12:28:52 +0000
Message-ID: <259879.c1827743352@nixpkgs.nixlore.dev>
In-Reply-To: <259879@nixpkgs.nixlore.dev>
References: <259879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259879#issuecomment-1827743352
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds If `libpng` exists in the scope it will be passed, so the default would be ignored. (see also https://github.com/NixOS/nixpkgs/pull/131271)
