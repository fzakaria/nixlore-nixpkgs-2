From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hackage2nix: user error (Error in $: Failed reading: not a valid json value. Expecting object value at '}')
Date: Wed, 19 May 2021 08:28:39 +0000
Message-ID: <123600.c843872435@nixpkgs.nixlore.dev>
In-Reply-To: <123600@nixpkgs.nixlore.dev>
References: <123600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123600#issuecomment-843872435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofc let's say I was tired xD `nix-env -qaP --json -f ~/nixpkgs2 --arg config "{ allowAliases = false; }" --arg overlays '[]' ` solved my issue.
