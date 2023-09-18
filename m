From: "duijf" <duijf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] poetry2nix: mark poetry insecure
Date: Mon, 18 Sep 2023 09:19:16 +0000
Message-ID: <254002.c1723038369@nixpkgs.nixlore.dev>
In-Reply-To: <254002@nixpkgs.nixlore.dev>
References: <254002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254002#issuecomment-1723038369
X-GitHub-Login: duijf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This backport of https://github.com/NixOS/nixpkgs/pull/253959 was applied to the `nixos-23.05` branch. 

It looks like `poetry2nix` is now broken on 23.05 as it depends on requests 2.28.2. If backporting https://github.com/NixOS/nixpkgs/commit/5253398b78bd4e024fd766588cf18a79bf9a1aa2 is an option, that should fix evals again?

Alternatively, if backporting is not an option, we could bump the requests dependency for `poetry2nix` in isolation?

(Trying to extract a minimal repro out of our internal stuff)
