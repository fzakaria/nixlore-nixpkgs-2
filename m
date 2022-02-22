From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml: enable parallel building
Date: Tue, 22 Feb 2022 19:00:01 +0000
Message-ID: <150128.c1048115084@nixpkgs.nixlore.dev>
In-Reply-To: <150128@nixpkgs.nixlore.dev>
References: <150128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150128#issuecomment-1048115084
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of last year, such failures were never observed starting from a clean state, in spite of heavy testing: https://github.com/ocaml/ocaml/issues/10235#issuecomment-782100584.

Maybe to be sure, parallel building can be restricted to OCaml versions dating from 2019 or after.
