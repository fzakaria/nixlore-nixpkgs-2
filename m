From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ofborg: aarch64-darwin builders are not timing out
Date: Fri, 29 Apr 2022 20:48:07 +0000
Message-ID: <170816.c1113714167@nixpkgs.nixlore.dev>
In-Reply-To: <170816@nixpkgs.nixlore.dev>
References: <170816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170816#issuecomment-1113714167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about changing ``nix-collect-garbage`` to ``timeout -k 8h nix-collect-garbage``?
