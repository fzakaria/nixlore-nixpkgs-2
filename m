From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] element{-desktop,}: 1.10.7 -> 1.10.8
Date: Fri, 22 Apr 2022 09:24:22 +0000
Message-ID: <166352.c1106235851@nixpkgs.nixlore.dev>
In-Reply-To: <166352@nixpkgs.nixlore.dev>
References: <166352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166352#issuecomment-1106235851
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h this is apparently because updating these packages only changes a JSON file and thus the `builtins.unsafeGetAttrPos`-check in `ofborg/src/maintainers.nix` doesn't work. I don't have the time to think of a good fix though, sorry!

@sumnerevans until this is fixed, please piing me directly when updating element, then I'll be able to respond quicker and take care of the backports more actively, thanks :)
