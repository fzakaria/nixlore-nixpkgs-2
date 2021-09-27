From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: fix vim-plug plugins
Date: Mon, 27 Sep 2021 21:55:23 +0000
Message-ID: <138349.c928328395@nixpkgs.nixlore.dev>
In-Reply-To: <138349@nixpkgs.nixlore.dev>
References: <138349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138349#issuecomment-928328395
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Thanks for that! that was, indeed, the issue. However, after fixing that, `gruvbox`, (declared with `plug.plugins = [ pkgs.vimPlugins.gruvbox ];`) still does not work.
