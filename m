From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing tests on aarch64-linux
Date: Mon, 08 Nov 2021 00:23:18 +0000
Message-ID: <145022.c962712286@nixpkgs.nixlore.dev>
In-Reply-To: <145022@nixpkgs.nixlore.dev>
References: <145022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145022#issuecomment-962712286
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145022` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.pytest-sanic
- python39Packages.pytest-sanic

  3 packages failed to build:

- dyndnsc
- python38Packages.json-logging
- python39Packages.json-logging

  10 packages built:

- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sanic-testing
- python39Packages.entrance
- python39Packages.entrance-with-router-features
- python39Packages.sanic
- python39Packages.sanic-auth
- python39Packages.sanic-testing
