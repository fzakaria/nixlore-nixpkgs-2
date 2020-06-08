From: "swflint" <swflint@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to import pandas when using `nix run`
Date: Mon, 08 Jun 2020 16:33:47 +0000
Message-ID: <89811.c640738341@nixpkgs.nixlore.dev>
In-Reply-To: <89811@nixpkgs.nixlore.dev>
References: <89811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89811#issuecomment-640738341
X-GitHub-Login: swflint
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run --help`  has as summary "run a shell in which the specified packages are available".  That would seem to include making a library available.  Perhaps clarifying that in `nix run`'s help message would have prevented this.  It does also seem that having both can cause problems, especially if it requires digging deep into documentation to understand the difference.
