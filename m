From: "circular17" <circular17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazpaint: Mark as broken
Date: Sun, 09 Oct 2022 08:50:38 +0000
Message-ID: <181093.c1272491682@nixpkgs.nixlore.dev>
In-Reply-To: <181093@nixpkgs.nixlore.dev>
References: <181093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181093#issuecomment-1272491682
X-GitHub-Login: circular17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that there is an error in the documentation:
https://nix-tutorial.gitlabpages.inria.fr/nix-tutorial/getting-started.html

It is written that the command to install a package is ``nix-env -i package_name`` but when I tried it, the Terminal was waiting forever and nothing happened. It seems the correct parameter is ``-iA`` instead of ``-i`` according to this website:
https://nixos.org/manual/nix/stable/package-management/basic-package-mgmt.html

In this second website, there is another command that is proposed that also get stuck:
``nix-env -qaP firefox``

What worked for me to find packages is the website https://search.nixos.org/packages

I found out this info in this video: https://youtu.be/AGVXJ-TIv3Y?t=3777
