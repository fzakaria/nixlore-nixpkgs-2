From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixops 1.7: failed build
Date: Wed, 05 Jul 2023 12:22:46 +0000
Message-ID: <241492.c1621650334@nixpkgs.nixlore.dev>
In-Reply-To: <241492@nixpkgs.nixlore.dev>
References: <241492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241492#issuecomment-1621650334
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2.7 is EOL, we probably need some extra override(s) here <https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/package-management/nixops/default.nix>.

I am not planning to invest any time into python2.7 things at this point.
