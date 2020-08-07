From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipr: init at 0.0.12
Date: Fri, 07 Aug 2020 00:44:34 +0000
Message-ID: <94810.c670260026@nixpkgs.nixlore.dev>
In-Reply-To: <94810@nixpkgs.nixlore.dev>
References: <94810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94810#issuecomment-670260026
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the following error, so something with bubblewrap is not working out.
```sh
[nix-shell:~/.cache/nixpkgs-review/pr-94810]$ ./results/pipr/bin/pipr
bubblewrap installation not found. Please make sure you have `bwrap` on your path, or supply --no-isolation to disable safe-mode
```
Result of `nixpkgs-review pr 94810` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- pipr
