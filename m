From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.angstrom 0.14.1 and update of all affected packages (encore, git)
Date: Tue, 30 Jun 2020 17:24:53 +0000
Message-ID: <91865.c651934443@nixpkgs.nixlore.dev>
In-Reply-To: <91865@nixpkgs.nixlore.dev>
References: <91865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91865#issuecomment-651934443
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably should check if the test skipping for `git` and `git-unix` also works on darwin. It breaks on aarch64, I guess it's simpler to disable the tests there than to patch the whole test suite.
