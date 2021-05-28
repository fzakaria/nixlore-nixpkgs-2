From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: main R23 -> R24
Date: Fri, 28 May 2021 16:28:33 +0000
Message-ID: <124587.c850533490@nixpkgs.nixlore.dev>
In-Reply-To: <124587@nixpkgs.nixlore.dev>
References: <124587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124587#issuecomment-850533490
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I think this is fine for unstable. The other versions are still available under `beam.packages.erlangRXX`. Regarding `relxExe`, I think it should be removed, since relx is now intended to be used as a library by rebar3, and no longer produces a working standalone executable.
