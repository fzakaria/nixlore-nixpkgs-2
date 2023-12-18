From: "viperML" <viperML@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains EAP products
Date: Mon, 18 Dec 2023 09:45:01 +0000
Message-ID: <194114.c1859954277@nixpkgs.nixlore.dev>
In-Reply-To: <194114@nixpkgs.nixlore.dev>
References: <194114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194114#issuecomment-1859954277
X-GitHub-Login: viperML
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discoussion in the NixOS discord, apparently you can use a netfilter such an EAP IDE can't phone back to jetbrains, skipping the update check.

This is done by @spikespaz in their dotfiles with ja-netfilter:

https://github.com/spikespaz/dotfiles/blob/master/users/jacob/programs/jetbrains.nix
https://github.com/spikespaz/dotfiles/blob/master/packages/ja-netfilter/base.nix

Perhaps it could be convenient to have the netfilter wrappers in nixpkgs?
