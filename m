From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lief` python package cannot be imported
Date: Wed, 22 Nov 2023 10:35:41 +0000
Message-ID: <208779.c1822510801@nixpkgs.nixlore.dev>
In-Reply-To: <208779@nixpkgs.nixlore.dev>
References: <208779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208779#issuecomment-1822510801
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `  LD_LIBRARY_PATH = "${pkgs.stdenv.cc.cc.lib}/lib";` to mkShell fixed my workaround nix shell
