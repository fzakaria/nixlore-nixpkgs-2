From: "petrosagg" <petrosagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.9.4 -> 0.10.0
Date: Wed, 24 Nov 2021 10:56:32 +0000
Message-ID: <147176.c977762704@nixpkgs.nixlore.dev>
In-Reply-To: <147176@nixpkgs.nixlore.dev>
References: <147176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147176#issuecomment-977762704
X-GitHub-Login: petrosagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone more knowledgeable looks at this, is there a way to avoid skipping tests that use the network in a nix derivation? The tests are just spinning up a server listening on localhost and test communication
