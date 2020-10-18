From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-3: delete
Date: Sun, 18 Oct 2020 13:04:43 +0000
Message-ID: <100770.c711165177@nixpkgs.nixlore.dev>
In-Reply-To: <100770@nixpkgs.nixlore.dev>
References: <100770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100770#issuecomment-711165177
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I update the package to ns3.32 does that address your concern ? It should be just a matter of changing version+hash (same aomount of work than removing it :) ).
I've packaged DCE for nix but not upstreamed it yet.
One problem I have with DCE is that I wanted to have it compile on nix with the kernel associated with it since the main interest of DCE is to run determinisitc experimentation with a linux kernel. But this is not straightforward and also DCE only supports older linux (up to 4.4 IIRC). The other maintainer (Hajime Tazaki) is currently working towards upstreaming the Linux Kernel Library in linux, and I expect DCE to be "revived" once that's done. But as often with this kind of project (academic/teams of ~1person), it takes a long time :'(
