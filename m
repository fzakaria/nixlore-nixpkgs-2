From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.trytond: 5.8.0 -> 5.8.1
Date: Fri, 04 Dec 2020 02:39:49 +0000
Message-ID: <105826.c738523365@nixpkgs.nixlore.dev>
In-Reply-To: <105826@nixpkgs.nixlore.dev>
References: <105826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105826#issuecomment-738523365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105826` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- octoprint
- python37Packages.alerta-server
- python37Packages.sentry-sdk
- python38Packages.alerta-server
- python38Packages.sentry-sdk
- python39Packages.alerta-server
- python39Packages.sentry-sdk

  3 packages built:

- python37Packages.trytond
- trytond (python38Packages.trytond)
- python39Packages.trytond

python37Packages.sentry-sdk
```
INTERNALERROR> OSError: [Errno 24] Too many open files
```
