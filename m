From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Wed, 26 Aug 2020 18:49:51 +0000
Message-ID: <95536.c681059233@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-681059233
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 I think the difference which I noted in the [blog post](https://fzakaria.com/2020/08/11/caching-your-nix-shell.html); is that when doing performing a `nix-store --query --requisites` on a `.drv`; the result is the **transitive closure** for a source deployment for all _buildInputs_
> 
> This is actually not the desired outcome when caching the _buildInputs_; rather we want the immediate build-time dependencies of our derivation (_mkShell_) but for each dependency, only include their run-time dependencies.

Ok. Thanks for clarification.
