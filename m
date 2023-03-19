From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luasnip: rename to LuaSnip
Date: Sun, 19 Mar 2023 17:33:50 +0000
Message-ID: <221781.c1475335514@nixpkgs.nixlore.dev>
In-Reply-To: <221781@nixpkgs.nixlore.dev>
References: <221781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221781#issuecomment-1475335514
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does overriding `pname` (in overrides.nix) solve the issue? I think that should be done instead of renaming the attribute in the mean time, before we figure out how to normalize attribute names in the update script.
