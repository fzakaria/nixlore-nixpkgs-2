From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_agda_2.6.3_=E2=86=92_2.6.4?=
Date: Mon, 09 Oct 2023 12:46:03 +0000
Message-ID: <259572.c1752945599@nixpkgs.nixlore.dev>
In-Reply-To: <259572@nixpkgs.nixlore.dev>
References: <259572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259572#issuecomment-1752945599
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, but I'll have to close. Since Agda is implemented in Haskell, it is available on [Hackage](hackage.haskell.org/package/Agda). As such, it is automatically updated together with all other Haskell packages. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/HACKING.md for details of that process. The fact that Agda is updated as part of the Haskell packages isn't documented AFAIK, so feel free to document that in https://nixos.org/manual/nixpkgs/stable/#maintaining-the-agda-package-set-on-nixpkgs and ping me on the PR.
