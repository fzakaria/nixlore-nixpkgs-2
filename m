From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ipfs: Only set ReadWritePaths when hardened
Date: Tue, 12 Apr 2022 08:55:48 +0000
Message-ID: <166340.c1096394034@nixpkgs.nixlore.dev>
In-Reply-To: <166340@nixpkgs.nixlore.dev>
References: <166340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166340#issuecomment-1096394034
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I broke this in #165252.
Next time please ping the author of the changes that broke something because then I would have seen this PR much sooner. I only found this PR accidentally.

Also consider adding a test to test if the autoMount option works, so it doesn't break again in the future.
