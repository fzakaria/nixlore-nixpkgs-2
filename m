From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated neovim config breaks plugins (shouldn't enable filetype detection nor syntax highlighting)
Date: Wed, 14 Apr 2021 11:04:30 +0000
Message-ID: <118953.c819433105@nixpkgs.nixlore.dev>
In-Reply-To: <118953@nixpkgs.nixlore.dev>
References: <118953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118953#issuecomment-819433105
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started a fix. Note that it's not specific to neovim, neovim leverages vimrcContent that just inconditionnally adds this bit of config along with nocompatible for vim (for no reason). We've a similar issue in neovim core https://github.com/neovim/neovim/pull/14361
