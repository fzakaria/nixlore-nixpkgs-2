From: "iivvaannxx" <iivvaannxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: executing 'git': No such file or directory` when executing `nixos-rebuild switch` with `doas`
Date: Fri, 25 Aug 2023 05:52:58 +0000
Message-ID: <251254.c1692801748@nixpkgs.nixlore.dev>
In-Reply-To: <251254@nixpkgs.nixlore.dev>
References: <251254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251254#issuecomment-1692801748
X-GitHub-Login: iivvaannxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried executing `doas sh -c 'echo $PATH'` and the output was the same as `doas env`. Seems that it's not inheriting the correct path neither.

If I install git through the `environment.systemPackages` then it works as expected (even though the `$PATH` remains the same as before). 

Although I would prefer to keep using the `home-manager` git version, as it has a module which abstracts out some of the configuration.
