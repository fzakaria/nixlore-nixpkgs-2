From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:35:18 +0000
Message-ID: <194345.c1266834904@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1266834904
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I initially tried just running `nix copy` inside a derivation but that didn't work well,

What was the failure?

If `nix copy` can be made to work inside a derivation I think that's a better approach.  This has to be recursive nix in either case, so it's no worse there.  And on the upside, it won't duplicate the narinfo-file-creation code already in nix.
