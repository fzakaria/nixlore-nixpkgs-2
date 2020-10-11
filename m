From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tools: add desktopConfiguration option (to seed configuration into configuration.nix)
Date: Sun, 11 Oct 2020 03:45:17 +0000
Message-ID: <100199.c706645192@nixpkgs.nixlore.dev>
In-Reply-To: <100199@nixpkgs.nixlore.dev>
References: <100199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100199#issuecomment-706645192
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just my 2¢, but I wouldn't block the release on this new feature. If it is deemed to be really desirable, I guess backporting this self-contained feature early in the release process wouldn't be an issue.

It's not like this was a regression, we've been generating the commented-out section for a good while, so going with it for just a bit longer isn't going to cause problems.
