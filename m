From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: remove unused pkgs and cleanup
Date: Sun, 07 May 2023 19:58:35 +0000
Message-ID: <230548.c1537528238@nixpkgs.nixlore.dev>
In-Reply-To: <230548@nixpkgs.nixlore.dev>
References: <230548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230548#issuecomment-1537528238
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boost167 and boost171 were actually already removed incl. their nix files. I now also removed some other outdated nix files of boost pkgs not referenced any more and simplified some logical expressions which were always true or false because the version tested against was long gone.

Let me know if this is too much, I can revert to the simpler version.

nixpkgs-review didn't indicate any changes on other packages for x86_64-linux.
