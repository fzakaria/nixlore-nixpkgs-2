From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomplate: add reminder to switch to go 1.20
Date: Wed, 03 May 2023 13:27:56 +0000
Message-ID: <229672.c1533030955@nixpkgs.nixlore.dev>
In-Reply-To: <229672@nixpkgs.nixlore.dev>
References: <229672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229672#issuecomment-1533030955
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Forgot to mention:

In order to test with go 1.20 I edited `all-packages.nix` locally and run `nix-shell -p gomplate -I nixpkgs=. --run 'gomplate -h'`.

To my understanding, that should be enough, but I'm a nix newbie so... please double-check.
