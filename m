From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expat: 2.4.4 -> 2.4.5
Date: Sat, 19 Feb 2022 22:52:16 +0000
Message-ID: <160826.c1046119027@nixpkgs.nixlore.dev>
In-Reply-To: <160826@nixpkgs.nixlore.dev>
References: <160826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160826#issuecomment-1046119027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`perlPackages.XMLParser` is in the dependency chain of nix through mdbook, cargo, git, openssh, libfido2, systemd-minimal, intltool and perl XML-Parser and the ofborg-eval-lib-tests currently fail because of that which means every PR against staging is red.
