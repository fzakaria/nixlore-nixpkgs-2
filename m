From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] neovim: generate init.lua by default
Date: Tue, 09 Jan 2024 13:08:38 +0000
Message-ID: <222907.c1883033879@nixpkgs.nixlore.dev>
In-Reply-To: <222907@nixpkgs.nixlore.dev>
References: <222907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222907#issuecomment-1883033879
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linsui it's actually a layer below programs.neovim: programs.neovim.configure uses pkgs.wrapNeovim which internally uses pkgs.wrapNeovimUnstable but the stable wrapper does not expose all options of the unstable wrapper.  But yes it is different layer.
