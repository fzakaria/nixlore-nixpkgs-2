From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: as login shell via module
Date: Tue, 28 Nov 2023 17:41:35 +0000
Message-ID: <258957.c1830370473@nixpkgs.nixlore.dev>
In-Reply-To: <258957@nixpkgs.nixlore.dev>
References: <258957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258957#issuecomment-1830370473
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wouldn't work correctly as is according to K900, since it ignores stuff like environment.variables, it needs a full on module.
