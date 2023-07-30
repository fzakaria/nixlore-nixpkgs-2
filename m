From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 30 Jul 2023 11:49:02 +0000
Message-ID: <246169.c1657118681@nixpkgs.nixlore.dev>
In-Reply-To: <246169@nixpkgs.nixlore.dev>
References: <246169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246169#issuecomment-1657118681
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also all-packages.nix should be change to emacs = emacs29;

> But only on unstable, right?

Should I change that?

Then there is no point for `pkg.emacs29-*` (which currently exist on unstable?)
Also in that case, new addition is also expected:

`emacs-pgtk = emacs29-pgtk`
