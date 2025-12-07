From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Sun, 07 Dec 2025 22:46:22 +0000
Message-ID: <216245.c3623667473@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-3623667473
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just want to mention, I tried executing `howdy-gtk` just to try in a `nixpkgs-review` shell and I got the following after entering my password in a popup by polkit for authentification : `Error executing /nix/store/9czwf59hwcvgissaw2kzrakdnsj1sgfk-howdy-3.0.0/lib/howdy-gtk/init.py: Permission denied`

I'm not sure what's at fault but I suspect it's the python wrapper. If anyone has more experience with python/wrapping/polkit auth, I could use some help.



> Sorry again to ping you, could you please solve the merge conflict/rebase the PR please ?

It's not essential for testing and will keep happening until a majority of approvals to merge is reached. I'd rather rebase once that's done if that's fine.
