From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 11:42:25 +0000
Message-ID: <167971.c1093947753@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093947753
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `git bisect start --first-parent` which should give me the complete merge commits (like staging) and works faster when doing rebuilds. Then I read what changed in that merge and look for possible candidates. 
I look at https://channels.nix.gsc.io/nixos-unstable/history for the history of `unstable` and look for the first good commit and bisect between those.
