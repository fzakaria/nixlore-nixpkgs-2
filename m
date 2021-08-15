From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.plenary-nvim: don't build from luaPackages.plenary-nvim
Date: Sun, 15 Aug 2021 16:48:49 +0000
Message-ID: <134098.c899080290@nixpkgs.nixlore.dev>
In-Reply-To: <134098@nixpkgs.nixlore.dev>
References: <134098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134098#issuecomment-899080290
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the lua+vim plugin needs some more work. It is most important to automatically deal with dependencies but plenary has no dependencies (maybe luassert but it is bundled) so it's fine to revert to the vim way.
