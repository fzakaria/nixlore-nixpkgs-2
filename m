From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin bootstrap tools compilation issue with custom prefix
Date: Fri, 29 Apr 2022 17:39:38 +0000
Message-ID: <131254.c1113563257@nixpkgs.nixlore.dev>
In-Reply-To: <131254@nixpkgs.nixlore.dev>
References: <131254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131254#issuecomment-1113563257
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently [posted to discourse](https://discourse.nixos.org/t/error-building-some-packages-on-darwin-with-custom-nix-location/18316) so OP is definitely still affected.

@rb2k, there is [precedence](https://github.com/NixOS/nixpkgs/commit/5f506b95f9f6290f4c46f523cc3f5cef581c5666?branch=5f506b95f9f6290f4c46f523cc3f5cef581c5666) for adding `-headerpad_max_install_names` to `LDFLAGS` btw.
So I believe you're at least on the right trail with that.
