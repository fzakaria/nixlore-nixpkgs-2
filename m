From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Sun, 14 Feb 2021 05:36:10 +0000
Message-ID: <104694.c778730408@nixpkgs.nixlore.dev>
In-Reply-To: <104694@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#issuecomment-778730408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `pythonImportsCheckPhase` is indeed ran, however there are no tests in the archive from Pypi. I very much don't want to fetch this package from github as it is split in multiple repos and don't want to have the burden of checking them all to update this package. Plus, it uses the buildozer tool which I know nothing about.

fine for me. Then just add ``doCheck = false;`` and a comment that building from source was not feasible because of buildozer and multiple repos.
