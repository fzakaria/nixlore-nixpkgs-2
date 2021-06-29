From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: rename nixos-rebuild to nixos-config
Date: Tue, 29 Jun 2021 00:37:36 +0000
Message-ID: <100578.c870140845@nixpkgs.nixlore.dev>
In-Reply-To: <100578@nixpkgs.nixlore.dev>
References: <100578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100578#issuecomment-870140845
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't think we should do this purely for the sake of renaming it. This renaming provides almost zero benefit at a huge cost.

Instead we should keep this possibility in mind for when we might do a bigger redesign of the NixOS CLI, such as perhaps with Flakes, or with a general modernization or UX improvement, similar to the Nix CLI. When that happens, a name change comes at no cost, as people will be relearning a new interface anyways.
