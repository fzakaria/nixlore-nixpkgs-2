From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3Relx: link executables to bin dir and remove unnecessary dependency
Date: Sat, 05 Jun 2021 23:47:18 +0000
Message-ID: <124779.c855311382@nixpkgs.nixlore.dev>
In-Reply-To: <124779@nixpkgs.nixlore.dev>
References: <124779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124779#issuecomment-855311382
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's working I'm happy to merge this.
I will make a PR for the mix side of things and investigate further there.

Of course I'm happy to keep the setup hooks for the beamDeps in buildMix and buildRebar3. It's just a matter of finding how to remove those references to erlang and elixir.
