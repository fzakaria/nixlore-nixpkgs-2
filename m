From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoreconf cannot find libtool out of /usr/bin
Date: Fri, 24 Feb 2023 22:02:45 +0000
Message-ID: <218092.c1444580605@nixpkgs.nixlore.dev>
In-Reply-To: <218092@nixpkgs.nixlore.dev>
References: <218092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218092#issuecomment-1444580605
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should not install compilation related tools from configuration.nix or with nix-env. All compilation adjacent tasks should be only handled with nix-shell (or nix develop).
