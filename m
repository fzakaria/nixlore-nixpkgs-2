From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel oops in i915 when opening libreoffice
Date: Fri, 20 Aug 2021 21:29:11 +0000
Message-ID: <134934.c902967868@nixpkgs.nixlore.dev>
In-Reply-To: <134934@nixpkgs.nixlore.dev>
References: <134934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134934#issuecomment-902967868
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is caused by a regression present since 5.10.56, it's fixed in the latest 5.10.

Patch which introduced this: [20210727163024.3536962-2-jason@jlekstrand.net](https://lore.kernel.org/stable/20210727163024.3536962-2-jason@jlekstrand.net/)
Patch which fixed this: [20210809113022.49484-1-jsg@jsg.id.au](https://lore.kernel.org/stable/20210809113022.49484-1-jsg@jsg.id.au/)

This is fixed by #134692 ([progress](https://nixpk.gs/pr-tracker.html?pr=134692))
