From: "jaen" <jaen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 not bulding on mac M1 due to failed checks
Date: Tue, 13 Jul 2021 07:59:34 +0000
Message-ID: <130012.c878866711@nixpkgs.nixlore.dev>
In-Reply-To: <130012@nixpkgs.nixlore.dev>
References: <130012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130012#issuecomment-878866711
X-GitHub-Login: jaen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so running `./bootstrap && ./rebar3 ct` seems to fail the same way when ran in `nix shell nixpkgs#beam.packages.erlangR23.erlang`. I guess that can be reported to the upstream then?
