From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim
Date: Sun, 06 Aug 2023 22:11:26 +0000
Message-ID: <247585.c1666979412@nixpkgs.nixlore.dev>
In-Reply-To: <247585@nixpkgs.nixlore.dev>
References: <247585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247585#issuecomment-1666979412
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

very strange

`nix build github:NixOS/nixpkgs/5faab29808a2d72f4ee0c44c8e850e4e6ada972f#neovim` builds for me

but store path is different to what is shown in your build logs
`
ls -lah result
lrwxrwxrwx 1 kirillvr users 56 Aug  7 08:07 result -> /nix/store/xxah79nrnf27blvj23390wf59afhpdja-neovim-0.9.1
`

is there a chance that you can reproduce this in `nixos-rebuild build-vm` ?
