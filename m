From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: swift on nixos can't compile hello world: error: undefined reference to '__dso_handle'
Date: Thu, 12 Oct 2023 03:39:05 +0000
Message-ID: <242779.c1758862619@nixpkgs.nixlore.dev>
In-Reply-To: <242779@nixpkgs.nixlore.dev>
References: <242779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1758862619
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also when I try to run swift or swiftc on my (recent NixOS-unstable) system, with the nix-shell command in https://github.com/NixOS/nixpkgs/issues/242779#issuecomment-1734561750, I get an illegal instruction. I don't get that with the old 0218941ea68b4c625533bead7bbb94ccce52dceb commit.
