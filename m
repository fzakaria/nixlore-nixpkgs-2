From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-ghc-9.2.x.nix: overrides
Date: Sat, 09 Oct 2021 15:45:27 +0000
Message-ID: <141095.c939317180@nixpkgs.nixlore.dev>
In-Reply-To: <141095@nixpkgs.nixlore.dev>
References: <141095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141095#issuecomment-939317180
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've reached a good stopping point here. There's an issue with `alex` that doesn't seem to have a corresponding `head.hackage` patch for it, so I'll have to make a separate PR if I can fix that. This is ready to review.

Edit: I fixed the issue with `alex`, the patch we were applying broke the build so it was as simple as removing it.
