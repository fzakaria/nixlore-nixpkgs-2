From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkDerivation doesn't support dot directories as src/srcs/sources
Date: Sun, 01 Jan 2023 20:14:40 +0000
Message-ID: <208615.c1368526515@nixpkgs.nixlore.dev>
In-Reply-To: <208615@nixpkgs.nixlore.dev>
References: <208615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208615#issuecomment-1368526515
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any fix to this issue is likely to take a long time due to the fact that it will probably mean a world rebuild.

You can, and probably should for other reasons too, fix this now by using `builtins.path` as described [here](https://nix.dev/anti-patterns/language#reproducibility-referencing-top-level-directory-with). Or use another directory like `./src`.
