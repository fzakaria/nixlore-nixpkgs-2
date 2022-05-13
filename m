From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: move matrix services into their category
Date: Fri, 13 May 2022 08:36:54 +0000
Message-ID: <172819.c1125797576@nixpkgs.nixlore.dev>
In-Reply-To: <172819@nixpkgs.nixlore.dev>
References: <172819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172819#issuecomment-1125797576
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. Those names should not be touched, and are not redundant. Conduit for example explicitly requested to be packaged as matrix-conduit, and the module name should match the pname if possible.

What is redundant though is the new module file path: `./services/matrix/matrix-conduit.nix`. I think this could safely be shortened to `./services/matrix/conduit.nix` (same for the others)
