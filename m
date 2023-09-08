From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic white screens seconds after launch
Date: Fri, 08 Sep 2023 08:59:57 +0000
Message-ID: <253887.c1711326669@nixpkgs.nixlore.dev>
In-Reply-To: <253887@nixpkgs.nixlore.dev>
References: <253887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253887#issuecomment-1711326669
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running Heroic from the branch I just pushed (command below) to see if it resolves the issue.  I've changed the Electron version the package uses to match that of the upstream package, as there seems to be a regression in the latest version of Electron.
```sh
nix shell github:aidalgol/nixpkgs/heroic-white-screen-fix#heroic -c heroic
```
