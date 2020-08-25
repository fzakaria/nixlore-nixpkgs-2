From: "basilgood" <basilgood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onedark-vim: Error detected while processing package
Date: Tue, 25 Aug 2020 14:24:22 +0000
Message-ID: <96062.c680057406@nixpkgs.nixlore.dev>
In-Reply-To: <96062@nixpkgs.nixlore.dev>
References: <96062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96062#issuecomment-680057406
X-GitHub-Login: basilgood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mjlbach It's a vim8 native package manager behavior.
Nixpkgs follows the same behavior. 
In this case (onedark.vim) it's a colorscheme plugin and they probably didn't expect from a colorscheme plugin to contain an autoload folder and so autoload it's not loaded.
Same thing with dracula colorscheme and probably with some other plugins which does not follow vim8 pack rules.
But nvim-lsp in my experience works out of the box either in start or opt.
