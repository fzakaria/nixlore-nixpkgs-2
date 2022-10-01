From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 13:12:45 +0000
Message-ID: <193903.c1264362551@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264362551
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a mistake in the manual, look at the generated plugins they all pname: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vim/plugins/generated.nix

Using "name" instead of pname will break the install because the name has the prefix "vimplugin-".

Do you want to update the manual xD ?
