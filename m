From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: 1.10.2 -> 1.11.3
Date: Sun, 08 Jan 2023 09:49:26 +0000
Message-ID: <209591.c1374780933@nixpkgs.nixlore.dev>
In-Reply-To: <209591@nixpkgs.nixlore.dev>
References: <209591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209591#issuecomment-1374780933
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixosTests.paperless:
> 
> Package is missing a meta section. If the package is using runCommand please make sure to inherit or create a meta section.

A meta section seems to be present when looking at https://github.com/NixOS/nixpkgs/blob/37c6a32f8078d6dd795debadd89e9dc869f28845/nixos/tests/paperless.nix#L3

Could this be some sort of mistake within `nixpkgs-review-checks`?
