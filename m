From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Tue, 04 Jan 2022 20:50:11 +0000
Message-ID: <144811.c1005160687@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-1005160687
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to ping some other people that may understand this issue better (since it seems related to be a bug on nix itself), and it seems that issue is affecting more and more people (specially people new to Nix).

CC @roberth @regnat @lovesegfault.

For context, this seems to be the root cause of the issue: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-962470903
