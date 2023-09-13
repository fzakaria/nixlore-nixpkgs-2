From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-bqf: add plugin dependencies
Date: Wed, 13 Sep 2023 13:38:20 +0000
Message-ID: <253581.c1717654865@nixpkgs.nixlore.dev>
In-Reply-To: <253581@nixpkgs.nixlore.dev>
References: <253581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253581#issuecomment-1717654865
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the part that's optional is that the `zf` mapping is an optional feature? I think it makes sense to keep the `fzf` dependency optional, since it is pretty simple to enable the feature (by adding `fzfWrapper` to `configure.packages.*.start`)
