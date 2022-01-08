From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multimc: unstable-2021-09-08 -> 0.6.14
Date: Sat, 08 Jan 2022 17:37:09 +0000
Message-ID: <150285.c1008074433@nixpkgs.nixlore.dev>
In-Reply-To: <150285@nixpkgs.nixlore.dev>
References: <150285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150285#issuecomment-1008074433
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It tried to package `multimc-bin` but it looks like it can't find the $HOME directory and tries to write to nix store.
![image](https://user-images.githubusercontent.com/96225281/148653826-610b6820-e1e6-4498-8d08-2bce3cabc613.png)

I pushed the derivation in my PR but i run out of ideas about fixing this.

Also multimc doesn't push their binary tarballs with versioned names. So with every version update the package will be broken.

Edit: Nvm i didn't see the new flag. I also added it to `multimc-bin`. It launches now.
