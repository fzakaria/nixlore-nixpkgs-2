From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reduce closure size of mkShell
Date: Wed, 10 Feb 2021 09:49:37 +0000
Message-ID: <112633.c776585404@nixpkgs.nixlore.dev>
In-Reply-To: <112633@nixpkgs.nixlore.dev>
References: <112633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112633#issuecomment-776585404
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as long as it doesn't break back-compat. If it is moved to the stdenv, the user can select `pkgs.stenvNoCC.mkShell`. And `pkgs.mkShell` becomes an alias to `pkgs.stdenv.mkShell`.
