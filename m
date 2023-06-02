From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnat doesn't work with `nix run`
Date: Fri, 02 Jun 2023 15:26:17 +0000
Message-ID: <235585.c1573925821@nixpkgs.nixlore.dev>
In-Reply-To: <235585@nixpkgs.nixlore.dev>
References: <235585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235585#issuecomment-1573925821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same with `nix run nixpkgs#gcc` etc.  The heuristics just doesn't work here, so `meta.mainProgram` would need to be set explicitly.
