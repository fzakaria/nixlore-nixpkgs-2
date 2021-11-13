From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree: cleanup, take maintainership
Date: Sat, 13 Nov 2021 09:33:56 +0000
Message-ID: <145647.c967925174@nixpkgs.nixlore.dev>
In-Reply-To: <145647@nixpkgs.nixlore.dev>
References: <145647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145647#issuecomment-967925174
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting CC is required for cross-compilation (since Make doesn't pick CC up from the environment automatically). (I noticed since the build broken on my cross-compilation jobset due to the change, I've been hit by this before with the escaping :cry: )
