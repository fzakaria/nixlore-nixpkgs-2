From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] haskellPackages: update stackage and hackage
Date: Thu, 28 Apr 2022 07:47:38 +0000
Message-ID: <169513.c1111860187@nixpkgs.nixlore.dev>
In-Reply-To: <169513@nixpkgs.nixlore.dev>
References: <169513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169513#issuecomment-1111860187
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our build report has two things failing because `libpulseaudio` is failing to build on Darwin, `haskellPackages.pulse-simple` and `haskellPackages.essence-of-live-coding-pulse`.  The `libpulseaudio` failure appear to be introduced by https://github.com/NixOS/nixpkgs/pull/160097.  There is a little discussion of it in https://github.com/NixOS/nixpkgs/pull/169336.
