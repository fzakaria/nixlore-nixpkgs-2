From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.fuzzy-nvim: fix by changing dependency
Date: Sun, 13 Aug 2023 15:18:18 +0000
Message-ID: <248879.r1575848383@nixpkgs.nixlore.dev>
In-Reply-To: <248879@nixpkgs.nixlore.dev>
References: <248879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248879#pullrequestreview-1575848383
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lgtm since `fzy-lua-native` is not packaged, as telescope-fzy-native only depends on it as a git submodule, not as a plugin: https://github.com/nvim-telescope/telescope-fzy-native.nvim/blob/282f069504515eec762ab6d6c89903377252bf5b/lua/telescope/_extensions/fzy_native.lua#L6

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
