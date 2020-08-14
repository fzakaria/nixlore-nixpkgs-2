From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mist: remove
Date: Fri, 14 Aug 2020 22:53:33 +0000
Message-ID: <95421.c674302699@nixpkgs.nixlore.dev>
In-Reply-To: <95421@nixpkgs.nixlore.dev>
References: <95421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95421#issuecomment-674302699
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff mostly LGTM, except the alias is a little too long. I'd follow something closer to https://github.com/NixOS/nixpkgs/blob/8c95378ef9b4b5e7ba52c73aa8554d53cd635327/pkgs/top-level/aliases.nix#L580

If you want, you could still include the migration guide, though people could also find that on their own. I might also move the ``mist`` section up to somewhere in the file where it makes a little more sense than directly at the end. maybe somewhere alphabetically.
