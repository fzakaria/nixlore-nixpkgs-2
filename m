From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Tue, 22 Nov 2022 16:00:24 +0000
Message-ID: <189539.c1323900327@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1323900327
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this. Sorry if I'm missing something obvious, but if I'd like to use this not just to package someone else's Node package for Nix, but also to develop/maintain my own, how does one get a Nix shell with the package's dependencies in it? 

For example, if I've got a Node package in a git repo, and I'd like to use `buildNpmPackage` to build it and test it using Nix, how would I go about creating a Nix shell for the package such that I could do:

```sh
% nix develop
...
bash-5.1$ npm build
```

where all the Node dependencies needed for the `npm build` step are either copied or symlinked to `./node_modules`?
