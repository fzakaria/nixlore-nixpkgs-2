From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Documentation improvements for the CMake infrastructure
Date: Wed, 01 Jun 2022 18:32:13 +0000
Message-ID: <147119.c1143995939@nixpkgs.nixlore.dev>
In-Reply-To: <147119@nixpkgs.nixlore.dev>
References: <147119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147119#issuecomment-1143995939
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would be the benefit of separating the mass-rebuild stuff, which is caused by some comment/documentation update, for the rest of the documentation update?

The first thing that comes to mind: the documentation can get merged faster. Not only because there's no mass-rebuild, but also because things touching stdenv requires more attention/review (IMHO), and e.g. personally I don't feel comfortable merging staging/stdenv changes.
