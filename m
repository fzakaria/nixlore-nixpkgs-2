From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: wrong node directory
Date: Wed, 31 Aug 2022 17:23:36 +0000
Message-ID: <189104.c1233215467@nixpkgs.nixlore.dev>
In-Reply-To: <189104@nixpkgs.nixlore.dev>
References: <189104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189104#issuecomment-1233215467
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/e50697278bf4ff7a1dfc30cbb44f17832d1d1250/pkgs/development/tools/continuous-integration/github-runner/default.nix#L249-L253

sounds like it needs both, node12 and node16

old node versions are needed for backward compatibility
