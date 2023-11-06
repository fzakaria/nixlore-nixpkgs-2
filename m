From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenLDAP: All SSL/TLS BINDs fail in nixos-unstable
Date: Mon, 06 Nov 2023 01:27:05 +0000
Message-ID: <258833.c1793941299@nixpkgs.nixlore.dev>
In-Reply-To: <258833@nixpkgs.nixlore.dev>
References: <258833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258833#issuecomment-1793941299
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some more digging with trace level logs. I am getting in LDAP: `connection_read(12): unable to get TLS client DN, error=49 id=1000` after this commit, previous commit has no problem.
