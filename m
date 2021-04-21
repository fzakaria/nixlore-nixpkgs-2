From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init: devshell for hands-on onboarding
Date: Wed, 21 Apr 2021 15:23:38 +0000
Message-ID: <119966.c824149711@nixpkgs.nixlore.dev>
In-Reply-To: <119966@nixpkgs.nixlore.dev>
References: <119966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119966#issuecomment-824149711
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would keep it simple for now, e.g. just have shell.nix with a `buildInputs = [ nixpkgs-fmt ... ]` (and even that might be going to far, since nixpkgs doesn't *have* a standard formatting at the moment). I don't want to enshrine `numtide/devshell` as the "blessed" way of doing devshells, in particular because some of the things you listed are already (intended to be) addressed in the Nix UI. For instance, `nix` already has a command to create projects from a template. And there is an issue for adding MotD to `nix develop` and other commands (https://github.com/NixOS/nix/issues/4610).
