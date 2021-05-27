From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Thu, 27 May 2021 21:06:29 +0000
Message-ID: <121583.c849941452@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#issuecomment-849941452
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you'd want to reduce the review time this PR is taking, breaking it into parts might prove helpful.

Help me here to define the list of parts and order of it:

[WIP] Outline:
1) Define multiple registries abstraction.
2) Move current VSCode registry to the new abstraction. (No OpenVSX.)
3) CLI nix-prefetch-coderegistry-msmarketplace
4) CLI nix-prefetch-coderegistry-openvsx
5) Add OpenVSX registry.
6) Add OpenVSX extensions.
7) Routines for automating updating of MS registry.
8) Routines for automating updating of OpenVSX registry.
9) ?

Thoughts?
