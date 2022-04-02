From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] steam-fhs: remove unecessary symlink
Date: Sat, 02 Apr 2022 19:34:06 +0000
Message-ID: <166773.c1086708422@nixpkgs.nixlore.dev>
In-Reply-To: <166773@nixpkgs.nixlore.dev>
References: <166773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166773#issuecomment-1086708422
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unsure, it might still be used by someone downstream to tweak the FHS / Runtime Env
> 
> It does not evaluate as-is (see failing ofborg-eval job).

Ah, right, got confused and was thinkng of `pkgs/build-support/build-fhs-userenv-bubblewrap/`, yes that inherit should no longer be there. Pushing change.
