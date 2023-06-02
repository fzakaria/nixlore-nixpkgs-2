From: "stteague" <stteague@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flamp: init at 2.2.07
Date: Fri, 02 Jun 2023 03:52:28 +0000
Message-ID: <234613.c1573106487@nixpkgs.nixlore.dev>
In-Reply-To: <234613@nixpkgs.nixlore.dev>
References: <234613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234613#issuecomment-1573106487
X-GitHub-Login: stteague
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM now, but I'm unsure about the entries in `nativeBuildInputs` and `buildInputs`. I'll leave this to another maintainer.
> 
> Don't forget to squash your commits into one.

I have done research, recompiling, and testing. The build inputs have been greatly reduced. That was my fault for pulling those in from the fldigi build without realizing flamp really doesn't need radio control and audio stuff since fldigi/flrig are the programs that do that stuff. Sorry, first time doing this.

On squashing commits: I was asked before to make the addition of myself as maintainer as a separate commit, so I made it two for now. Let me know if you want me to make it one, though, and I'll do that.
