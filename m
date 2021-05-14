From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: 2.3.10 -> 2.3.11
Date: Fri, 14 May 2021 12:07:51 +0000
Message-ID: <122980.c841202831@nixpkgs.nixlore.dev>
In-Reply-To: <122980@nixpkgs.nixlore.dev>
References: <122980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122980#issuecomment-841202831
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the fallback paths are for the Hydra build of the Nix jobset, not for Nix built from Nixpkgs.

So I don't _think_ we need to change them again, but would be great to have confirmation.
