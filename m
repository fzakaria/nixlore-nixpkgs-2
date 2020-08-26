From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld doesn't find libevent
Date: Wed, 26 Aug 2020 20:48:44 +0000
Message-ID: <96356.c681115920@nixpkgs.nixlore.dev>
In-Reply-To: <96356@nixpkgs.nixlore.dev>
References: <96356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96356#issuecomment-681115920
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are supposed to run the compiler inside nix-shell with appropriate dependencies available: https://nixos.wiki/wiki/FAQ/I_installed_a_library_but_my_compiler_is_not_finding_it._Why%3F
