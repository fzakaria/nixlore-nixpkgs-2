From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Wed, 21 Apr 2021 14:43:58 +0000
Message-ID: <119966.c824118179@nixpkgs.nixlore.dev>
In-Reply-To: <119966@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#issuecomment-824118179
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a devshell to nixpkgs seems like a good idea, but I don't understand why it needs a dependency on an external project (`numtide/devshell`) and use a non-standard way of specifying devshells (`devshell.toml`). There are some ideas about adding TOML as an alternative format for specifying flakes (see https://github.com/NixOS/nix/commit/1dc3f5355a3786cab37a4de98ca46a859e015d89) but until we have that in Nix we shouldn't do it here, it just makes things confusing to users.
