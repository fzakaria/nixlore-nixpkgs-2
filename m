From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add osxkeychainSupport option
Date: Wed, 10 Feb 2021 18:34:36 +0000
Message-ID: <112503.c776921845@nixpkgs.nixlore.dev>
In-Reply-To: <112503@nixpkgs.nixlore.dev>
References: <112503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112503#issuecomment-776921845
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the changes @primeos, I like them and adjusted my code.

With your tip I could also test creating a derivation without `osxkeychain` helper which worked properly in a nix-shell with `nix-shell -I nixpkgs=$(pwd) -p "git.override { osxkeychainSupport = false; }"`.

The changes in my last commit hasn't forced a new build as the derivations have not changed :-)
