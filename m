From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 16:07:37 +0000
Message-ID: <121713.c835414481@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835414481
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, we still kinda need the information about all broken builds for the mark-broken script.

That's right yeah, but that script only needs to be executed *once* per merge cycle and when Hydra is finished building an evaluation, whereas we may want to update the build report multiple times.
