From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pre-commit: fix hook-tmpl
Date: Fri, 03 Dec 2021 04:40:29 +0000
Message-ID: <148353.r822246922@nixpkgs.nixlore.dev>
In-Reply-To: <148353@nixpkgs.nixlore.dev>
References: <148353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148353#pullrequestreview-822246922
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move pre-commit out of `python-packages.nix`, it's an application and not a module.
