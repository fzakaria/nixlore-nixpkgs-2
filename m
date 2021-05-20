From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: add shell completion, xhs symlink
Date: Thu, 20 May 2021 02:10:08 +0000
Message-ID: <123738.c844627956@nixpkgs.nixlore.dev>
In-Reply-To: <123738@nixpkgs.nixlore.dev>
References: <123738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123738#issuecomment-844627956
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I see that's indeed [how Arch uses it](https://github.com/archlinux/svntogit-community/blob/53e3f405ead20e7196ca77219d679c40dc114473/trunk/PKGBUILD#L35) at least.

So not sure why it doesn't work with ZSH, since I end up with the `_xh` file in the output: `/nix/store/6n91rd9cssnj6kjigmlfcq6yq9q22dim-xh-0.10.0/share/zsh/site-functions/_xh`
