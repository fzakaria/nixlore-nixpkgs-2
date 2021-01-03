From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.Pyro4: Fix hanging tests on darwin
Date: Sun, 03 Jan 2021 05:39:14 +0000
Message-ID: <108269.c753571554@nixpkgs.nixlore.dev>
In-Reply-To: <108269@nixpkgs.nixlore.dev>
References: <108269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108269#issuecomment-753571554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108269` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python37Packages.flower
- python38Packages.flower

  13 packages failed to build:

- octoprint
- python38Packages.alerta-server
- python38Packages.sentry-sdk
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

  14 packages built:

- python37Packages.Pyro4
- python37Packages.alerta-server
- python37Packages.celery
- python37Packages.django-raster
- python37Packages.djmail
- python37Packages.kombu
- python37Packages.sentry-sdk
- python38Packages.Pyro4
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.kombu
- python39Packages.Pyro4
- python39Packages.kombu

The other build failures are unrelated to this PR and I am fixing them in another one.
