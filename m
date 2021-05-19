From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hackage2nix: user error (Error in $: Failed reading: not a valid json value. Expecting object value at '}')
Date: Wed, 19 May 2021 11:17:33 +0000
Message-ID: <123600.c844004018@nixpkgs.nixlore.dev>
In-Reply-To: <123600@nixpkgs.nixlore.dev>
References: <123600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123600#issuecomment-844004018
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably should unset the nix related environment in the script (`NIX_PATH`, `NIXPKGS_*`).
