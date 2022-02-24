From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pwgen_secure: fix missing words.txt
Date: Thu, 24 Feb 2022 20:57:35 +0000
Message-ID: <161585.c1050257277@nixpkgs.nixlore.dev>
In-Reply-To: <161585@nixpkgs.nixlore.dev>
References: <161585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161585#issuecomment-1050257277
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg Could also add missing meta.mainProgram attribute so that `nix run nixpkgs#pwgen-secure` starts the right bin.
