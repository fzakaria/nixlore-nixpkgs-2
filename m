From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm detects a node version different from the one in the shell
Date: Mon, 21 Aug 2023 05:31:42 +0000
Message-ID: <250427.c1685668944@nixpkgs.nixlore.dev>
In-Reply-To: <250427@nixpkgs.nixlore.dev>
References: <250427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250427#issuecomment-1685668944
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exactky, nodePackages_latest is the node version used to install a particular oackage (pnpm in your case ) . so pnpm will think that node is 20.5 (latest) when what yiu want is 18
