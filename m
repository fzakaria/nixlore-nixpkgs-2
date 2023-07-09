From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij stopped working
Date: Sun, 09 Jul 2023 13:55:56 +0000
Message-ID: <216961.c1627723611@nixpkgs.nixlore.dev>
In-Reply-To: <216961@nixpkgs.nixlore.dev>
References: <216961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216961#issuecomment-1627723611
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not clear on whether this is specific to Nix(OS), but if it is, I think this is best resolved by performing a check for whether the problematic cache is present and print a warning if so. Is that possible?
