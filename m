From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos test ref/02 normalise test driver nix expressions
Date: Mon, 07 Jun 2021 17:53:02 +0000
Message-ID: <125973.c856141921@nixpkgs.nixlore.dev>
In-Reply-To: <125973@nixpkgs.nixlore.dev>
References: <125973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125973#issuecomment-856141921
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a code owner i am also interested in knowing why certain changes are made. all the changes that are made to the nixos integration test driver are usually well explained, but not in this case. you're "fixing" random things and mix that with the changes that were initially supposed to be made, without explaining it.

i completely oppose that we do text substitution on the name of the binary, that everything is changed from env vars to parameters (but still supports env vars), etc. etc., this all looks like random rewrites  for no reason.
