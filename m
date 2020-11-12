From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: init at 3.10a1
Date: Thu, 12 Nov 2020 23:58:54 +0000
Message-ID: <100384.c726415771@nixpkgs.nixlore.dev>
In-Reply-To: <100384@nixpkgs.nixlore.dev>
References: <100384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100384#issuecomment-726415771
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `nix-env --install --attr nixpkgs.python3` installs `python38`, but `nix-env install python3` installs `python3-3.10.0a1`. Also `nix-env -u` will try to upgrade both `python3-3.9.0` and `python3-3.8.6` to `python3-3.10.0a1`.
