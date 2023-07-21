From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nc4nix: init at unstable-2022-08-06
Date: Fri, 21 Jul 2023 10:12:45 +0000
Message-ID: <197370.c1645344105@nixpkgs.nixlore.dev>
In-Reply-To: <197370@nixpkgs.nixlore.dev>
References: <197370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197370#issuecomment-1645344105
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future reference, we should refrain from adding packages that have either:
* no release - this means the project is not stable yet
* no license - this makes it illegal to duplicate the project as you don't have the permissions for it.

If you encounter this situation, try to work with upstream, or use your personal repository to hold the package. After all, Nix makes it easy to maintain different package sets.
