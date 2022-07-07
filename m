From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krusader does not run, and does not run well...
Date: Thu, 07 Jul 2022 03:50:15 +0000
Message-ID: <178445.c1177026740@nixpkgs.nixlore.dev>
In-Reply-To: <178445@nixpkgs.nixlore.dev>
References: <178445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178445#issuecomment-1177026740
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

krusader in a KDE session on NixOS is perfectly fine - it appears though that it's impure and looking for something in the global environment and not finding those without various KDE components present.
