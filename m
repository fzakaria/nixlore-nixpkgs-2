From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel AX210 family (Framework Laptop wifi) regression between kernel 6.4.15 and 6.5.1
Date: Wed, 01 Nov 2023 03:20:07 +0000
Message-ID: <255288.c1788344779@nixpkgs.nixlore.dev>
In-Reply-To: <255288@nixpkgs.nixlore.dev>
References: <255288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255288#issuecomment-1788344779
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected the commit, and it turned out to be quite straightforward.
https://github.com/NixOS/nixpkgs/commit/c4c5e2a4d3a7b382a058a5d67e650e1bcea1421f is the bad commit.

Conveniently though, https://github.com/NixOS/nixpkgs/commit/21cb9b713093e2ed4973997e79a229bc0d30d64f fixed the problem!
