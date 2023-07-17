From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: davinci-resolve
Date: Mon, 17 Jul 2023 21:19:14 +0000
Message-ID: <244049.c1638897746@nixpkgs.nixlore.dev>
In-Reply-To: <244049@nixpkgs.nixlore.dev>
References: <244049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244049#issuecomment-1638897746
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, yeah lets close this one so anyone else looking references that issue.

You can always build off my working branch for now if you need the tool but hopefully I get a review and merge soon on my PR


NIXPKGS_ALLOW_UNFREE=1 nix build --impure github:jshcmpbll/nixpkgs/jc/davinci_registration_payload#davinci-resolve
