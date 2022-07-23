From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs wrapper loads autoloads redundantly
Date: Sat, 23 Jul 2022 06:26:00 +0000
Message-ID: <181175.c1193070848@nixpkgs.nixlore.dev>
In-Reply-To: <181175@nixpkgs.nixlore.dev>
References: <181175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181175#issuecomment-1193070848
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow, removing this broke `tramp` from emacs-overlay. I have to manually run `M-x load-library tramp-autoloads` or anything depending on autoloaded tramp functions errors out with "no such function".

I do disable `package.el` as my site-lisp directory is managed by Nix. Is this configuration no longer recommended/supported? Is there a way to just engage package.el's autoload mechanism without allowing it to access the network or install packages?
