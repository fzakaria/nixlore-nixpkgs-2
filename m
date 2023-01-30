From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: Allow built-in libraries to clash
Date: Mon, 30 Jan 2023 19:27:37 +0000
Message-ID: <213577.c1409214852@nixpkgs.nixlore.dev>
In-Reply-To: <213577@nixpkgs.nixlore.dev>
References: <213577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213577#issuecomment-1409214852
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does cross x86 -> arm64 work at all with ocaml? I thought it only worked for platforms which can execute one-another

yup, a few patches are required but we set it up successfully in our ocaml-focused nix-overlays. Example working PR:

https://github.com/nix-ocaml/nix-overlays/pull/621
