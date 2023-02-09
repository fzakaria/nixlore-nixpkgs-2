From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: 2.3.2 -> 3.4.1
Date: Thu, 09 Feb 2023 14:55:27 +0000
Message-ID: <204005.c1424318566@nixpkgs.nixlore.dev>
In-Reply-To: <204005@nixpkgs.nixlore.dev>
References: <204005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204005#issuecomment-1424318566
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well it's obviously a NixOS issue (thus the package may already be fine as is, I haven't tested it yet, maybe I'll come to this later).
So I guess the best way to fix it, is to provide a NixOS option `programs.unityhub.enable` that does all the relevant things necessary to run it on NixOS without issues (i.e. set xdg-mime and maybe open the relevant port(s) on the firewall, or at least assert that this port needs to be open, so that the user can set it manually).

But I think this can be done in a separate PR.
