From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross: regression with armv7 pkgsStatic (error: C compiler cannot create executables)
Date: Sat, 06 Mar 2021 23:31:34 +0000
Message-ID: <114953.c792116767@nixpkgs.nixlore.dev>
In-Reply-To: <114953@nixpkgs.nixlore.dev>
References: <114953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114953#issuecomment-792116767
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I'm not sure where `hardeningUnsupportedFlags` are defined. I'm not sure where it should be defined in an appropriate manner for all compilers(?). The only current definition is in `pkgs/development/compilers/gcc/4.8/default.nix`. And it does not look like it would be automatically merged if it were to be inherited from a more global location.
