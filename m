From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.cdktf-cli: init at 0.0.19
Date: Fri, 16 Oct 2020 15:33:14 +0000
Message-ID: <99602.c710118359@nixpkgs.nixlore.dev>
In-Reply-To: <99602@nixpkgs.nixlore.dev>
References: <99602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99602#issuecomment-710118359
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the generated `node-packages.nix` seems to be broken. Could you revert the changes and try again?

```sh
cd pkgs/development/node-packages
git checkout HEAD~ node-packages.nix
./generate.sh
```

The commit message should also be updated from `cdktf-cli-next` to `cdktf-cli`.
