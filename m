From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run time closure of duplicity includes mesa drivers
Date: Sat, 03 Apr 2021 15:25:01 +0000
Message-ID: <118410.c812880164@nixpkgs.nixlore.dev>
In-Reply-To: <118410@nixpkgs.nixlore.dev>
References: <118410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118410#issuecomment-812880164
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to get rid of `propagatedBuildInputs` for Python packages entirely. https://github.com/NixOS/nixpkgs/pull/102613 shows how it could be done. After an RFC discussion on overriding of derivations I concluded we should use less Nix and instead use a file such as `$out/nix-support/python-packages` so https://github.com/NixOS/nixpkgs/pull/102613 won't go in.
