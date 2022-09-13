From: "douglastofoli" <douglastofoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync-v3 server doesn't seem to start
Date: Tue, 13 Sep 2022 23:53:13 +0000
Message-ID: <139728.c1246065465@nixpkgs.nixlore.dev>
In-Reply-To: <139728@nixpkgs.nixlore.dev>
References: <139728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139728#issuecomment-1246065465
X-GitHub-Login: douglastofoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update about `insync-v3`. It worked when i pinned a rev from github. To fix the broken URL I created an overlay to override the version and URL of current version on nixpkgs. 

[My insync-v3.nix](https://github.com/douglastofoli/nix-configs/blob/main/modules/programs/insync-v3.nix)
[My overlay](https://github.com/douglastofoli/nix-configs/blob/main/overlays/default.nix#L13)

[The original code](https://github.com/ajmasia/dotfiles/blob/e104d8e69405c1c1d915ab8957facdcc39c4d4c4/nixos/nixpkgs/packages.nix#L9)
