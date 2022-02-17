From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `switch-to-configuration` failing because Perl built incorrectly
Date: Thu, 17 Feb 2022 08:56:43 +0000
Message-ID: <160427.c1042713557@nixpkgs.nixlore.dev>
In-Reply-To: <160427@nixpkgs.nixlore.dev>
References: <160427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160427#issuecomment-1042713557
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fetched that path and the executable works
Check and repair the store `nix-store --verify --check-contents --repair`
