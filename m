From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs: fix splice through unsupported hosts
Date: Sat, 28 Jan 2023 17:31:31 +0000
Message-ID: <212832.c1407446402@nixpkgs.nixlore.dev>
In-Reply-To: <212832@nixpkgs.nixlore.dev>
References: <212832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212832#issuecomment-1407446402
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting trick. Could this also fix overriding a package that has `disabled = true` in `pkgs/development/interpreters/python/mk-python-derivation.nix`?

Yes, I think it could!
