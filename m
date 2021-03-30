From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-unstable: 2021-03-10 -> 2021-03-29
Date: Tue, 30 Mar 2021 15:31:52 +0000
Message-ID: <117981.c810358208@nixpkgs.nixlore.dev>
In-Reply-To: <117981@nixpkgs.nixlore.dev>
References: <117981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117981#issuecomment-810358208
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this update uses a version of Nix that Hydra isn't compatible with, causing errors like:

```
'nix flake info' returned exit code 1:
warning: unknown setting 'gc-check-reachability'
error: 'info' is not a recognised command
Try '/nix/store/rws148paj539g0si9jmdi59smj9bdwqs-nix-2.4pre20210317_8a5203d/bin/nix --help' for more information.
```
