From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exa: remove as unmaintained upstream
Date: Wed, 13 Sep 2023 08:46:53 +0000
Message-ID: <253683.c1717207731@nixpkgs.nixlore.dev>
In-Reply-To: <253683@nixpkgs.nixlore.dev>
References: <253683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253683#issuecomment-1717207731
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An override-able parameter exaAlias could be fine, as we already have {vi,vim}Alias for neovim [here](https://github.com/NixOS/nixpkgs/blob/9699c0636d4beda82205295465a89bf831c8813e/pkgs/applications/editors/neovim/wrapper.nix#L98)

and I find that weird too xD neovim is neither vim or vi so it's odd/confusing to create those aliases, especially as nix provides so many workarounds. Now that they are there I wont touch those but I feel we could have avoided that for eza/exa. Now I hope no one creates a new software called "exa" :s  

Anyway I dont feel strongly about this but just to show creating the aliases is not obvious for everyone.
