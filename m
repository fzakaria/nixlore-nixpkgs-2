From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-powerlevel10k does not provide the p10k executable
Date: Thu, 13 May 2021 18:06:11 +0000
Message-ID: <122783.c840734038@nixpkgs.nixlore.dev>
In-Reply-To: <122783@nixpkgs.nixlore.dev>
References: <122783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122783#issuecomment-840734038
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the p10k script to be available you need to source the theme like this:
```shell
nix-build -A zsh-powerlevel10k
source result/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
```
