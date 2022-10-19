From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-modules/fetch-rebar-deps: Fix incorrect usage of 'prePhases' attr
Date: Wed, 19 Oct 2022 13:04:48 +0000
Message-ID: <194267.c1283983651@nixpkgs.nixlore.dev>
In-Reply-To: <194267@nixpkgs.nixlore.dev>
References: <194267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194267#issuecomment-1283983651
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the `prePhases` attribute was (incorrectly) introduced in 50dd4a6cb2c8003d995459db7c9e8d8eee59cc08.
