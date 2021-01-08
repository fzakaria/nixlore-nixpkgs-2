From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3x vs Python3xFull # pkgs broken and overlay without effect
Date: Fri, 08 Jan 2021 18:34:49 +0000
Message-ID: <108773.c756926964@nixpkgs.nixlore.dev>
In-Reply-To: <108773@nixpkgs.nixlore.dev>
References: <108773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108773#issuecomment-756926964
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

any py-pkgs in `extraLibs` will not be recognized for `python38` (fails for `python38Full` independent of the nixpkgs channel [with `openblas-0.3.12`, too]) [please have a look at the updated issue]

----
The chip/pc is the same for both tries/executions, that's why I would expect that both pkgs fail or succeed (so that it is reproducible).
