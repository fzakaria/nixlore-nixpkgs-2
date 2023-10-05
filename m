From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 4d-minesweeper: init at 2.0
Date: Thu, 05 Oct 2023 20:20:11 +0000
Message-ID: <244054.c1749586840@nixpkgs.nixlore.dev>
In-Reply-To: <244054@nixpkgs.nixlore.dev>
References: <244054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244054#issuecomment-1749586840
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is failing:

> error: evaluation aborted with the following error message: 'Function called without required argument "godot-export-templates" at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-8/pkgs/games/4d-minesweeper/default.nix:10, did you mean "godot3-export-templates"?'

Maybe "godot-export-templates" => "godot3-export-templates"? (I haven't tested.)
