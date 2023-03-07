From: "NicolasGuilloux" <NicolasGuilloux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request: JetBrains `remote-dev-server`
Date: Tue, 07 Mar 2023 13:09:22 +0000
Message-ID: <153335.c1458143441@nixpkgs.nixlore.dev>
In-Reply-To: <153335@nixpkgs.nixlore.dev>
References: <153335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153335#issuecomment-1458143441
X-GitHub-Login: NicolasGuilloux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed to get it working now. These part of Jetbrains evolves quite fast, and no solution from above fullfills the remote dev server needs. The live patching does not seem to work anymore, and I get Nix errors while patching phpstorm remote.

I was wondering if `nix-ld` could fix that without the hassle of patching dynamically the files nor pre-executing the remote server by hand. I tried to set `programs.nix-ld.enable` to `true` but I get a new error shouting at me that I didn't set up properly NIX_LD even though I did, as far as I know.

Does anyone has a solution? It is one last lock I have from being completely free from my desktop :)
