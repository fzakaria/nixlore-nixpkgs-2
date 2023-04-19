From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-unwrapped: apply patch to fix the `#gsub!` directive
Date: Wed, 19 Apr 2023 01:12:46 +0000
Message-ID: <226323.c1513994983@nixpkgs.nixlore.dev>
In-Reply-To: <226323@nixpkgs.nixlore.dev>
References: <226323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226323#issuecomment-1513994983
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify this is a bugfix only patch that fixes a typo, without this `#gsub!` just doesn't work. I'm ok waiting a little longer since we might need to wait a bit before https://github.com/nvim-treesitter/nvim-treesitter/pull/4658 lands, but I don't see why we would need to reflect upstream's bugs
