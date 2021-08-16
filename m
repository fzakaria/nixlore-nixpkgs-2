From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypi-mirror: init at 4.0.6
Date: Mon, 16 Aug 2021 07:18:14 +0000
Message-ID: <134276.r730394425@nixpkgs.nixlore.dev>
In-Reply-To: <134276@nixpkgs.nixlore.dev>
References: <134276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134276#pullrequestreview-730394425
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks more like a CLI tool than a module. How about adding it to `all-packages.nix` (e. g., `pypi-mirror = with python3.pkgs; toPythonApplication python-pypi-mirror;`)?
