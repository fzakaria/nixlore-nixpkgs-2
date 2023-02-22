From: "ejgallego" <ejgallego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages_8_16.coq-lsp: init at 0.1.6+8.16
Date: Wed, 22 Feb 2023 05:39:22 +0000
Message-ID: <213397.c1439468468@nixpkgs.nixlore.dev>
In-Reply-To: <213397@nixpkgs.nixlore.dev>
References: <213397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213397#issuecomment-1439468468
X-GitHub-Login: ejgallego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Alizter I'd suggest packaging 0.1.6 which is just out.

coq-lsp is a standard dune package (an vscode extension) so as long as Coq kinda works things should be fine, it also obeys `COQLIB` and `COQPATH` if Nix is using them.
