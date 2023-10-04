From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Wed, 04 Oct 2023 00:57:50 +0000
Message-ID: <195512.c1745967090@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1745967090
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Has anyone made a patcher for v0.0.29? The patchers listed here don't seem to work at all. I keep getting this error when I try to run the proposed solution
> 
> ```
> ❯ nix run "github:steinerkelvin/dotfiles#discord-krisp-patch"
> 
> Cannot open file '/home/novaviper/.config/discord/0.0.28/modules/discord_krisp/discord_krisp.node'
> /nix/store/8282h0glfi8bv28j8z0g09hh37qfgicj-rizin-0.5.2/share/rizin/magic/archive, 139: Warning: New continuation level 2 is more than one larger than current level 0
> ERROR: core: hack: analysis op fail
> ```

pin the nixpkgs in the registry to your system revision and do `--override-input nixpkgs nixpkgs` to override it to your version
