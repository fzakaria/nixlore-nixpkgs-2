From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Mon, 31 Aug 2020 15:56:48 +0000
Message-ID: <95536.c683868479@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-683868479
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also happy to contribute to documentation for the new attribute unless the plan is to make progress on something more concrete. 

Should `mkShell` default to building the inputDerivation?
That would alleviate the "hidden" aspect of it. 

A really clean user experience would be to allow the following and have it return a dummy output maybe. 
```
nix-build shell.nix
```
