From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovimUtils.makeNeovimConfig: add pathDependencies
Date: Fri, 01 Nov 2024 00:09:14 +0000
Message-ID: <208029.c2451048286@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029#issuecomment-2451048286
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 to this PR, having a wrapper-esque PATH extension with derivations is very useful for neovim, particularly for consolidating dependencies inside the derivation and not requiring them more globally.

I think a great accompanying PR (not necessarily by author of this PR) to declutter and clarify `wrapNeovimUnstable` would be great. As it is, it's really obscure to use and honestly a little inflexible.
