From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim and coc-python: no python interpreter
Date: Wed, 11 Nov 2020 02:10:42 +0000
Message-ID: <98166.c725082330@nixpkgs.nixlore.dev>
In-Reply-To: <98166@nixpkgs.nixlore.dev>
References: <98166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98166#issuecomment-725082330
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@carletes for myself, I hotfixed jedi by explicitly providing path to its `site-packages`: https://github.com/newkozlukov/dotfiles/blob/7058ff268c6d802621135831b5271ecc781a7c2c/home/program/neovim/coc.nix#L5 (here `pylinters` comes from https://github.com/newkozlukov/dotfiles/blob/7058ff268c6d802621135831b5271ecc781a7c2c/overlays/pylinters.nix#L33 but probably most of this terrible messy hack is unnecessary; I just don't have time to clean it up)

I didn't check @t184256's solution now, but when I just opened this issue, `extraPython3Packages` didn't work (at least for me, at least with jedi)

Also, didn't know about `nvim-python3`, will look into where's it constructed and how - later

Thanks
