From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: 1.3.0 -> 1.6.0
Date: Thu, 09 Jul 2020 09:11:02 +0000
Message-ID: <92696.c656010435@nixpkgs.nixlore.dev>
In-Reply-To: <92696@nixpkgs.nixlore.dev>
References: <92696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92696#issuecomment-656010435
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A pythonPackages.certbot-dns-cloudflare` is failing.

We probably want to remove these packages from the python2 packageset.
