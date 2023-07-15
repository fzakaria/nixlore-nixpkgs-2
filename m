From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: fix remote dev server for IDEs
Date: Sat, 15 Jul 2023 16:15:07 +0000
Message-ID: <243533.c1636813475@nixpkgs.nixlore.dev>
In-Reply-To: <243533@nixpkgs.nixlore.dev>
References: <243533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243533#issuecomment-1636813475
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great idea @GenericNerdyUsername !

I have added a new commit where I moved all the logic for the patching in `linux.nix` as you've initially suggested and made it so I check for the existance of the right folder so now all packages work with it. This made `default.nix` way cleaner.

I have tried every single package exposed by this and they all work with the remote extension except dataspell and datagrip which are more different, so I am ignoring those. Those still however work normally, I have tested that!

![image](https://github.com/NixOS/nixpkgs/assets/3742502/700c19e9-3319-406a-87a8-02c6d7dc458b)
