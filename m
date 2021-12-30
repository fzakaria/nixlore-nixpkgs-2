From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi: web interface doesn't work
Date: Thu, 30 Dec 2021 11:15:17 +0000
Message-ID: <145116.c1002984074@nixpkgs.nixlore.dev>
In-Reply-To: <145116@nixpkgs.nixlore.dev>
References: <145116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145116#issuecomment-1002984074
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug into this and it turns out to be related to the way nix's `makeWrapper` creates symlinks. See https://github.com/NixOS/nixpkgs/pull/152675 for details and a fix/workaround.
