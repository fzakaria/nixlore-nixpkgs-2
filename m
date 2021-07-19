From: "DavidRConnell" <DavidRConnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neo4j error: compgen not found
Date: Mon, 19 Jul 2021 22:28:55 +0000
Message-ID: <130112.c882903322@nixpkgs.nixlore.dev>
In-Reply-To: <130112@nixpkgs.nixlore.dev>
References: <130112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130112#issuecomment-882903322
X-GitHub-Login: DavidRConnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running into the same error. Based on the provided suggestions, are we assuming builder needs to be set to `"${bashInteractive}/bin/bash"`? The [manual](https://nixos.org/manual/nix/stable/#ssec-derivation) states `mkDerivation` always uses `bash` (assumingly `"${bash}/bin/bash"`) does this mean it needs to be rewritten using `derivation` instead of `mkDerivation` or is there a way to force `mkDerivation` to use the `bashInteractive` version of `bash`?
