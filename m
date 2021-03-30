From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Tue, 30 Mar 2021 20:49:48 +0000
Message-ID: <118109.c810568333@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#issuecomment-810568333
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that it as interesting idea. I like it.
Just two comments for now:
1. Can the blocklist use `owner/repo`? There are some repos using the same name, e.g. `kakoune-rainbow` exists 3x on GitHub, which is already a problem for package names.
2. `parinfer-rust` is already a standalone package like `kak-lsp`, so it should be on the blocklist.

I’ll take a deeper look in the next days.
