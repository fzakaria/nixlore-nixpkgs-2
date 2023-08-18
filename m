From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: invalid Host header issue
Date: Fri, 18 Aug 2023 22:55:38 +0000
Message-ID: <250006.c1684521207@nixpkgs.nixlore.dev>
In-Reply-To: <250006@nixpkgs.nixlore.dev>
References: <250006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250006#issuecomment-1684521207
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 250006` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gitlab-runner

Unfortunately I get permission error when trying to run this command on linux x86_64 and arm:
```
patch: **** Can't create temporary file /run/user/0/nix-build-gitlab-runner-16.2.0-go-modules.drv-0/pplH939d : Permission denied
```
