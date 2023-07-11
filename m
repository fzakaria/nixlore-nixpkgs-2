From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: make possible to override goModules
Date: Tue, 11 Jul 2023 18:06:53 +0000
Message-ID: <241707.c1631266580@nixpkgs.nixlore.dev>
In-Reply-To: <241707@nixpkgs.nixlore.dev>
References: <241707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241707#issuecomment-1631266580
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking out if we can just rename all go-modules to goModules and change nix-update
adding `go-modules = goModules;` should work as a workaround
