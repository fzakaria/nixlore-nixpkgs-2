From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove hardcoded certificate path for curl
Date: Wed, 10 Feb 2021 17:43:45 +0000
Message-ID: <112580.c776890465@nixpkgs.nixlore.dev>
In-Reply-To: <112580@nixpkgs.nixlore.dev>
References: <112580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112580#issuecomment-776890465
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes sense, unless something doesn't honour NIX_SSL_CERT_FILE (which is set if nix is installed) it should get the cert bundle from the environment so it can be overridden. Builds have to include cacert as a dependency explicitly if needed.
