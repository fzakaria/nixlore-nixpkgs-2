From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keyd doest start deamon it appears
Date: Mon, 18 Sep 2023 08:27:17 +0000
Message-ID: <255838.c1722961344@nixpkgs.nixlore.dev>
In-Reply-To: <255838@nixpkgs.nixlore.dev>
References: <255838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255838#issuecomment-1722961344
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sticking a package into `environment.systemPackages' does not make it launch.

Have a look at this NixOS option instead: <https://search.nixos.org/options?channel=23.05&show=services.keyd.enable&from=0&size=50&sort=relevance&type=packages&query=keyd>
