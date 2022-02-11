From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: fix commit hash fetch for version string
Date: Fri, 11 Feb 2022 21:19:35 +0000
Message-ID: <159279.c1036632224@nixpkgs.nixlore.dev>
In-Reply-To: <159279@nixpkgs.nixlore.dev>
References: <159279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159279#issuecomment-1036632224
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but the `.git` directory is there at the time nix calculates the hash of the derivation, isn't it? That's where the lack of r13y can come from. Or at least that's how I understand the issue.
