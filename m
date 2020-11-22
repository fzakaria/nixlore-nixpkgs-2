From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] setup.sh: Support XDG_DATA_DIRS (bash completion in nix-shell)
Date: Sun, 22 Nov 2020 11:27:45 +0000
Message-ID: <103501.c731733238@nixpkgs.nixlore.dev>
In-Reply-To: <103501@nixpkgs.nixlore.dev>
References: <103501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103501#issuecomment-731733238
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm 

> One thing I didn't understand is; what kind of black magic auto-loads the completion? Is it part of bash itself to look for those files?

No black magic, just a shell script in the bash-completion package.

https://github.com/scop/bash-completion/blob/f7475cf2c0d60f690a0bd758e3fa84976017b99a/bash_completion#L2185-L2187

> Incidentally, I recently worked on unifying the bash completions outputs: #103421

That's great!
