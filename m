From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS/evalModules legacy cleanup
Date: Thu, 21 Sep 2023 23:01:00 +0000
Message-ID: <148315.c1730463318@nixpkgs.nixlore.dev>
In-Reply-To: <148315@nixpkgs.nixlore.dev>
References: <148315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148315#issuecomment-1730463318
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 `fixMergeModules` should really be fully deprecated, could you try that? It looks like Nixops [still uses it](https://github.com/NixOS/nixops/blob/fc9b55c55da62f949028143b974f67fdc7f40c8b/flake.nix#L82) even though it should've been removed [some time ago](https://github.com/NixOS/nixops/pull/1506), so a Nixops PR to remove that would be good. Nixpkgs would have to wait a bit with deprecation then though
