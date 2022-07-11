From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim-qt: support for custom wrapperArgs
Date: Mon, 11 Jul 2022 19:56:24 +0000
Message-ID: <180321.c1180807291@nixpkgs.nixlore.dev>
In-Reply-To: <180321@nixpkgs.nixlore.dev>
References: <180321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180321#issuecomment-1180807291
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we should adopt a generic way  to do that. What if you change it to a function that takes a "neovim" derivation as a parameter ? then you can generate a wrapped neovim and use it with all the GUIs ?
