From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/privacyidea: use `sudo(8)` that's configured via the module
Date: Fri, 10 Sep 2021 14:19:05 +0000
Message-ID: <137132.c916941165@nixpkgs.nixlore.dev>
In-Reply-To: <137132@nixpkgs.nixlore.dev>
References: <137132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137132#issuecomment-916941165
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We reference `pkgs.sudo` in a number of modules. I think this change makes sense to apply tree wide, to all modules referencing `sudo`.
