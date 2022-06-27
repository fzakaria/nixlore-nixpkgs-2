From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Mon, 27 Jun 2022 05:16:08 +0000
Message-ID: <178749.c1166877895@nixpkgs.nixlore.dev>
In-Reply-To: <178749@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#issuecomment-1166877895
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled in a patch from after the most recent release, and added a compiler flag which disables a specific warning, as those warnings (treated as errors) prevented compilation. Also as noted in the previous review, removed `cmake` as an extraneous dependency. See the recently mentioned issue for the issue behind the compiler flag.
