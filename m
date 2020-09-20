From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vimPlugins.markdown-preview: init at 2020-09-09
Date: Sun, 20 Sep 2020 16:48:48 +0000
Message-ID: <97781.c695808846@nixpkgs.nixlore.dev>
In-Reply-To: <97781@nixpkgs.nixlore.dev>
References: <97781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97781#issuecomment-695808846
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for putting this together, @iclanzan!

I'm not a maintainer of nixpkgs vim plugins, but I am interested in using this plugin, so I gave this a try. I got the error `Pre build and node is not found`. It looks like this is currently expecting a `node` executable to be on the path. Should this use a patch or something to change [the call to `node`](https://github.com/iamcco/markdown-preview.nvim/blob/813b927386a9b29a41ee2c3048b25dcdb8d49a11/autoload/mkdp/nvim/rpc.vim#L56) to use a nix-managed `node`?
