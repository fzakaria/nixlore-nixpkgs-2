From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Sun, 31 Jul 2022 18:18:23 +0000
Message-ID: <174473.c1200474220@nixpkgs.nixlore.dev>
In-Reply-To: <174473@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#issuecomment-1200474220
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For an easy step, I think it would be nice to allow to override make's -l by a setting separate from its -j which each machine could > configure. (EDIT: sounds like https://github.com/NixOS/nixpkgs/issues/124166) For a better scheduling, different nix builds 
> would have to "communicate together" by something better than this current-load metric. An attempt was in PR https://github.com/NixOS/nixpkgs/pull/143820

I am closing this PR, since it is not mergable in its current from and would probably cause real trouble on Hydra's build farm.
The above mentioned options, such as making `-l` overridable, or even better, the job server solution seem to be much more appropriate.
