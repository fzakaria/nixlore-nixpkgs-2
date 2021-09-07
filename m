From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lispPackages: add varjo
Date: Tue, 07 Sep 2021 05:37:48 +0000
Message-ID: <136927.c914004654@nixpkgs.nixlore.dev>
In-Reply-To: <136927@nixpkgs.nixlore.dev>
References: <136927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136927#issuecomment-914004654
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that you have included a new package, its future upgrades are handled automatically (using something like ./update-lisp-packages.sh) or they need manual intervention?

They are handled automatically. All I did was add a new line with "varjo" to `quicklisp-to-nix-systems.txt` and rerun the update script as described in the README in that folder.
