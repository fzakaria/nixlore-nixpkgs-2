From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.twisted fails to build on darwin
Date: Wed, 06 Apr 2022 16:59:09 +0000
Message-ID: <166912.c1090494759@nixpkgs.nixlore.dev>
In-Reply-To: <166912@nixpkgs.nixlore.dev>
References: <166912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166912#issuecomment-1090494759
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh crud, yep, you're right. This is because on Linux, this package overrides `patchPhase`: https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/python-modules/twisted/default.nix#L44
