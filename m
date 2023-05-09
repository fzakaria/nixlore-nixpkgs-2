From: "clhodapp" <clhodapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs.pkgs.treesit-grammars: init fake package
Date: Tue, 09 May 2023 05:05:21 +0000
Message-ID: <230751.c1539412153@nixpkgs.nixlore.dev>
In-Reply-To: <230751@nixpkgs.nixlore.dev>
References: <230751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230751#issuecomment-1539412153
X-GitHub-Login: clhodapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool! I keep managing to falsely convince myself that `linkFarm` doesn't do subfolders like this. Taking advantage of it makes this much cleaner that what I would have done.

There are definitely some benefits to putting this where you're putting it so that it fits more ergonomically with `emacsWithPackges`. I guess the emacs package maintainers will need to sign off on it being OK to structure things like this.

One thing I will say: if this is going to go into `nixpkgs`, you should probably fix it so that it uses the correct shared library extension when building for Darwin. My code didn't do that because I was lazy and all of my machines are Linux at present.
