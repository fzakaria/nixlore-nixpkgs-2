From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.*-nbclassic: fix build failure
Date: Sun, 07 Aug 2022 20:46:32 +0000
Message-ID: <185594.c1207482703@nixpkgs.nixlore.dev>
In-Reply-To: <185594@nixpkgs.nixlore.dev>
References: <185594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185594#issuecomment-1207482703
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, won't work, it also needs `bower` and another bunch of nodejs packages (I would probably be able to construct the nix files for the simple nodejs packages, but the bower stuff seems to be more important and idk how to integrate that.)
