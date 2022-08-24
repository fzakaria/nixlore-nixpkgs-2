From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins are loaded after $VIMRUNTIME ftplugin files
Date: Wed, 24 Aug 2022 14:13:01 +0000
Message-ID: <188167.c1225784045@nixpkgs.nixlore.dev>
In-Reply-To: <188167@nixpkgs.nixlore.dev>
References: <188167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188167#issuecomment-1225784045
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the detailed report <3 I would like to avoid reverting the MR since it improves on other issues.
What if you set the rtp after the packpath as advised here ?
https://discourse.nixos.org/t/neovim-runtimepath-broken/21003/5?u=teto

Would be nice to have a test to prevent this kind of regression. Anyone feel free to contribute.
