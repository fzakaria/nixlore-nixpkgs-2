From: "SergeyPoznyakAkvelon" <SergeyPoznyakAkvelon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Thu, 21 Oct 2021 14:02:53 +0000
Message-ID: <137870.c948649628@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-948649628
X-GitHub-Login: SergeyPoznyakAkvelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I'm pretty new with nix and this issue is currently preventing me from updating my packages because one of them depends on beautifulsoup. Is there any workaround I can use right now for this error?

Package that breaks for me is neovim-nightly (from the [unofficial community overlay](https://github.com/nix-community/neovim-nightly-overlay))

I don't want to switch nix channels if possible.

Thank you!

### Edit:
Never mind, this commit helped https://github.com/YorikSar/dotfiles/commit/8a701728ebf10ced069a282b9484090d35cb2ea8

Include this overlay and everything seems to work.
Thanks @YorikSar!
