From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Thu, 22 Apr 2021 09:19:49 +0000
Message-ID: <117881.c824681707@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-824681707
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu 22 Apr 2021, Michael Raskin wrote:
> 
> Hmm, looks like it doesn't get gfortran and gets frustrated about that?

Indeed:

    /nix/store/ra8yvijdfjcs5f66b99gdjn86gparrbz-bash-4.4-p23/bin/bash: gfortran: command not found

Interesting, I wonder why `gfortran` is a dependency for macOS but not for Linux. I have added it, rebased, and pushed.
