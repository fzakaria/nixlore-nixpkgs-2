From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Thu, 16 Sep 2021 15:55:37 +0000
Message-ID: <137601.c921026536@nixpkgs.nixlore.dev>
In-Reply-To: <137601@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#issuecomment-921026536
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure looks intermittent
> 
> ```
> Post job cleanup.
> Cachix: push
>   /home/runner/work/_actions/cachix/cachix-action/v10/dist/main/push-paths.sh /home/runner/.nix-profile/bin/cachix nixpkgs-ci 
>   cachix: CppStdException "Exception: path '/nix/store/fwgmz2mb1cjfpmqh81z4pqga3m83g93f-openblas-0.3.17.drv.chroot' is not valid; type: nix::InvalidPath"
>   Error: Action failed with error: Error: The process '/home/runner/work/_actions/cachix/cachix-action/v10/dist/main/push-paths.sh' failed with exit code 1
> ```
> 
> Tagging @domenkozar since maybe its a Cachix bug.

See https://github.com/cachix/cachix-action/issues/83
