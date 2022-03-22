From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pandoc-include: init at 1.2.0
Date: Tue, 22 Mar 2022 13:30:49 +0000
Message-ID: <164552.c1075182908@nixpkgs.nixlore.dev>
In-Reply-To: <164552@nixpkgs.nixlore.dev>
References: <164552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164552#issuecomment-1075182908
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this should be considered an application, i.e. not intended to be imported and used in a python program. If so, you should use `buildPythonApplication` instead and move the definition to `pkgs/top-level/all-packages.nix`.
>

@rnhmjoj Thanks, it appears you are right... That means I'll also have to modify that for the other pandoc filters I PR'd.
Will look into it asap (hopefully this week still)
