From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.chainer` build failure on x86_64-linux as of `734b6c0a`
Date: Thu, 03 Nov 2022 07:09:15 +0000
Message-ID: <199268.c1301718198@nixpkgs.nixlore.dev>
In-Reply-To: <199268@nixpkgs.nixlore.dev>
References: <199268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199268#issuecomment-1301718198
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not immediately clear to me why this is failing since our current version of six is 1.16.0:
https://github.com/NixOS/nixpkgs/blob/60974988b3e1e5d61341a5ef0357e7ae99fcf7f1/pkgs/development/python-modules/six/default.nix#L7-L9

and it hasn't been updated since 2021: https://github.com/NixOS/nixpkgs/commit/02d30961f489802ff24896c433abf9538731bb6d.
