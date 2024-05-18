From: "valodzka" <valodzka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Debian package states that sandbox must equal false for it to work on Debian but issue does not exist
Date: Sat, 18 May 2024 12:15:06 +0000
Message-ID: <250382.c2118804657@nixpkgs.nixlore.dev>
In-Reply-To: <250382@nixpkgs.nixlore.dev>
References: <250382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250382#issuecomment-2118804657
X-GitHub-Login: valodzka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we should document this in the documentation ?

This is briefly mentioned in the [nix documentation](https://nixos.org/manual/nix/stable/command-ref/conf-file#conf-sandbox-paths), but it’s practically impossible to find unless you know exactly what you're looking for.

> Depending on how Nix was built, the default value for this option may be empty or provide /bin/sh as a bind-mount of bash.
