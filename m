From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: vim-windowswap
Date: Sun, 30 Jan 2022 19:52:58 +0000
Message-ID: <157435.c1025217837@nixpkgs.nixlore.dev>
In-Reply-To: <157435@nixpkgs.nixlore.dev>
References: <157435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157435#issuecomment-1025217837
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a working definition as well:
   
```nix
vim-window-swap = pkgs.vimUtils.buildVimPlugin {
    name = "vim-window-swap";
    src = pkgs.fetchFromGitHub {
        owner = "wesQ3";
        repo = "vim-windowswap";
        rev = "15db3f697aa1fa696d99fcdc920c90cd2cec855e";
        sha256 = "S1CN0Dbb2BtZx4Jhafac2AltkzV2sPAixSESBXbn7/8=";
    };
};
```
