From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Tue, 31 Aug 2021 04:51:00 +0000
Message-ID: <136224.c908896739@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-908896739
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default nix caches the derivations, so it might be that it still doesn't work, but since the derivation is built it's happy now.

You could test with something like `nix-build -A font-cursor-misc --check` to force rebuilding (not 100% sure about the attribute name) with the different nix settings.
