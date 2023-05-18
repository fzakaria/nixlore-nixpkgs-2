From: "awall" <awall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo nixos-rebuild edit` doesn't use default editor
Date: Thu, 18 May 2023 03:47:14 +0000
Message-ID: <232558.c1552383896@nixpkgs.nixlore.dev>
In-Reply-To: <232558@nixpkgs.nixlore.dev>
References: <232558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232558#issuecomment-1552383896
X-GitHub-Login: awall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the insight. I set `EDITOR` to `nvim` using `environment.variables.EDITOR = "nvim";`, but this doesn't appear to change the root user's variable. I wrote a script with `echo "$EDITOR"`, and running with `sudo` prints `""`, while running with my user prints `"nvim"`.

Am I just misunderstanding how `environment.variables` works? Is it not meant to touch the root's environment?
