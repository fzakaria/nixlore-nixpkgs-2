From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Wed, 17 Jan 2024 20:47:13 +0000
Message-ID: <252057.c1896662526@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1896662526
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/281374, the `pkgs/by-name` check doesn't use fetch the tool impurely from the channel anymore, and instead uses a pinned version that needs to be updated separately. I'll close this PR for now as that was the main motivation and should address the concerns here.
