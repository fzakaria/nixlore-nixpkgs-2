From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clilol: init at 1.0.4
Date: Sat, 08 Jun 2024 01:36:45 +0000
Message-ID: <240994.c2155747483@nixpkgs.nixlore.dev>
In-Reply-To: <240994@nixpkgs.nixlore.dev>
References: <240994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240994#issuecomment-2155747483
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 240994` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- clilol
```
clilol> building '/nix/store/1z59np4hrrq6hgjcs0m7hy68ys8i8hjn-clilol.drv'
clilol> exporting https://git.mcornick.dev/mcornick/clilol.git (rev v1.0.4) into /nix/store/y84a1wg472mdhixdk26slyankw5mm7hh-clilol
clilol> Initialized empty Git repository in /nix/store/y84a1wg472mdhixdk26slyankw5mm7hh-clilol/.git/
clilol> fatal: unable to access 'https://git.mcornick.dev/mcornick/clilol.git/': SSL: no alternative certificate subject name matches target host name 'git.mcornick.dev'
clilol> fatal: unable to access 'https://git.mcornick.dev/mcornick/clilol.git/': SSL: no alternative certificate subject name matches target host name 'git.mcornick.dev'
clilol> fatal: unable to access 'https://git.mcornick.dev/mcornick/clilol.git/': SSL: no alternative certificate subject name matches target host name 'git.mcornick.dev'
clilol> fatal: unable to access 'https://git.mcornick.dev/mcornick/clilol.git/': SSL: no alternative certificate subject name matches target host name 'git.mcornick.dev'
clilol> Unable to checkout refs/tags/v1.0.4 from https://git.mcornick.dev/mcornick/clilol.git.
```
