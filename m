From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] baserow: 1.14.0 -> 1.17.2, baserow-front: init at 1.17.2, nixos/baserow: init, nixos/tests/baserow: init
Date: Tue, 10 Oct 2023 18:28:19 +0000
Message-ID: <236877.r1668558671@nixpkgs.nixlore.dev>
In-Reply-To: <236877@nixpkgs.nixlore.dev>
References: <236877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236877#pullrequestreview-1668558671
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking over the PR it would probably make sense to factor out the changes in `pkgs/build-support/node/fetch-yarn-deps/` into its own pr so it's easier to review and find. Btw `pkgs/django-cachalot/default.nix` is just a empty file
