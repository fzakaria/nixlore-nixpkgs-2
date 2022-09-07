From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37: 3.7.13 -> 3.7.14; python38: 3.8.13 -> 3.8.14
Date: Wed, 07 Sep 2022 22:50:28 +0000
Message-ID: <190205.c1239985630@nixpkgs.nixlore.dev>
In-Reply-To: <190205@nixpkgs.nixlore.dev>
References: <190205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190205#issuecomment-1239985630
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python37.pkgs.setuptools-scm is broken, because it requires importlib-metadata, which in turn requires setuptools-scm, which is why python37.tests are broken.
