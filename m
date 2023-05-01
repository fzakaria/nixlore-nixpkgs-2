From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.markdown-preview-nvim: fix plugin dependencies
Date: Mon, 01 May 2023 12:55:54 +0000
Message-ID: <229258.c1529682286@nixpkgs.nixlore.dev>
In-Reply-To: <229258@nixpkgs.nixlore.dev>
References: <229258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229258#issuecomment-1529682286
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Current version of package.json installs incorrect dependencies, the plugin expects [app](https://github.com/iamcco/markdown-preview.nvim/blob/master/app/package.json) dependencies instead of [root](https://github.com/iamcco/markdown-preview.nvim/blob/master/package.json).

That's right.
The change seems to be fine.
