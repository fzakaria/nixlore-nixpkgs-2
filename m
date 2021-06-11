From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add --use-substitutes option
Date: Fri, 11 Jun 2021 16:08:49 +0000
Message-ID: <126544.c859686550@nixpkgs.nixlore.dev>
In-Reply-To: <126544@nixpkgs.nixlore.dev>
References: <126544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126544#issuecomment-859686550
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it make sense to add this on line 211 and 252 as well?

the related `nix copy` option is: `--substitute-on-destination`. I can open another PR and see whether not using either should just enable substitution for all actions
