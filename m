From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs wrapper loads autoloads redundantly
Date: Sun, 24 Jul 2022 07:44:34 +0000
Message-ID: <181175.c1193265881@nixpkgs.nixlore.dev>
In-Reply-To: <181175@nixpkgs.nixlore.dev>
References: <181175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181175#issuecomment-1193265881
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also fully disable `package.el` since all of my emacs packages are installed via nix and noticed this change broke things for me.

>  Is there a way to just engage package.el's autoload mechanism without allowing it to access the network or install packages?

I'm interested in this as well.

Edit: Maybe this:

```
(package-activate-all)

Activate all installed packages.
The variable ‘package-load-list’ controls which packages to load.
```
