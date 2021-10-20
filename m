From: "uvNikita" <uvNikita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-synologydsm-api: init at 1.0.2
Date: Wed, 20 Oct 2021 18:40:51 +0000
Message-ID: <142359.c947937507@nixpkgs.nixlore.dev>
In-Reply-To: <142359@nixpkgs.nixlore.dev>
References: <142359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142359#issuecomment-947937507
X-GitHub-Login: uvNikita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use the [source](https://github.com/hacf-fr/synologydsm-api/releases/tag/v1.0.2) from GitHub which contains the tests.

The source code from github doesn't have `setup.py` or `setup.cfg` for some reason and therefore `buildPythonPackage` fails when I use it. Is there some better workaround for this?
