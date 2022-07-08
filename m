From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: remove vim-addon-manager support
Date: Fri, 08 Jul 2022 15:14:55 +0000
Message-ID: <179039.c1179100962@nixpkgs.nixlore.dev>
In-Reply-To: <179039@nixpkgs.nixlore.dev>
References: <179039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179039#issuecomment-1179100962
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rlupton20 @vquintin  I search github with "vam.knownPlugins" and found out you were using vam https://github.com/rlupton20/dotfiles/blob/e81ee1ec9623ee3d0eda99345f0b0e36ce617c16/vim.nix and https://github.com/vquintin/dotfiles/blob/bbd100b999024001ff0021f06b3a5869c8388aa0/nix/.nixpkgs/packages/dev/vim_custom/default.nix . Any hindsight ? you dont seem to use  any vam specific feature so would you be fine with me discarding vam to ease the maintainance of vim-related infra in nixpkgs ?
