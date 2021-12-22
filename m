From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config.nix: make sure all GHCs are added to packages.json
Date: Wed, 22 Dec 2021 20:17:25 +0000
Message-ID: <151563.c999838365@nixpkgs.nixlore.dev>
In-Reply-To: <151563@nixpkgs.nixlore.dev>
References: <151563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151563#issuecomment-999838365
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Take a look at line 9.

That only affects all attribute sets passed explicitly in the `inherit` clause.
