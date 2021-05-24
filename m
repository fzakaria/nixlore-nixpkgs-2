From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: fix wrong hash
Date: Mon, 24 May 2021 17:07:29 +0000
Message-ID: <124033.c847199293@nixpkgs.nixlore.dev>
In-Reply-To: <124033@nixpkgs.nixlore.dev>
References: <124033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124033#issuecomment-847199293
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm only getting that hash:
```console
$ GITLAB_RUNNER_VERSION=13.12.0; nix-prefetch-url --unpack https://gitlab.com/gitlab-org/gitlab-runner/-/archive/v$GITLAB_RUNNER_VERSION/gitlab-runner-v$GITLAB_RUNNER_VERSION.tar.gz
path is '/nix/store/0z1r3w6wwja6hazbv8y3ws0clk92chy5-gitlab-runner-v13.12.0.tar.gz'
01ajl7zka5fnph5zcnp3z6ir8xr81wzkam69gxazwjb3nbs642an
```
