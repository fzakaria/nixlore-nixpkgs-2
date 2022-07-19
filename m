From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: load client config from /etc, not the nix store
Date: Tue, 19 Jul 2022 11:16:39 +0000
Message-ID: <182080.c1188926648@nixpkgs.nixlore.dev>
In-Reply-To: <182080@nixpkgs.nixlore.dev>
References: <182080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182080#issuecomment-1188926648
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would now create a test case to make sure we don't break this again. Do you think that's something you could contribute?

https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/openldap.nix
