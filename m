From: "nickjanus" <nickjanus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: adds support for windows games
Date: Thu, 20 Jan 2022 02:08:45 +0000
Message-ID: <154238.c1017048644@nixpkgs.nixlore.dev>
In-Reply-To: <154238@nixpkgs.nixlore.dev>
References: <154238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154238#issuecomment-1017048644
X-GitHub-Login: nickjanus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The benefit of the wrapper is that it's quicker to rebuild when changing the default vs a conditional in the unwrapped derivation. So instead of rebuilding the entire minigalaxy derivation, nixos just needs to create some symlinks. The module is more a matter of opinion on my part. As someone who has used nixos, but not bothered much with creating/understanding packages, I really like the module system for simple, stupid configuration of packages. It also helps that options are searchable via cli/nixos.org, unlike optional args for derivations, not counting nixpkgs checkouts :smile:. 

Is there a best practice here? I'm happy to remove the wrapper/module and just use an optional arg if you feel strongly.
