From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: allowUnfree must be set in BOTH config.nix and configuration.nix when adding pinned unfree systemPackages
Date: Thu, 23 Dec 2021 23:54:35 +0000
Message-ID: <151860.c1000568487@nixpkgs.nixlore.dev>
In-Reply-To: <151860@nixpkgs.nixlore.dev>
References: <151860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151860#issuecomment-1000568487
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're Importing nixpkgs and not inheriting the main nixpkgs config so allowUnfree isn't passed to it
