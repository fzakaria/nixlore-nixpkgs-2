From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oh-my-git: init at 0.6.4
Date: Sun, 18 Apr 2021 03:13:51 +0000
Message-ID: <119642.r638289560@nixpkgs.nixlore.dev>
In-Reply-To: <119642@nixpkgs.nixlore.dev>
References: <119642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119642#pullrequestreview-638289560
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for creating the packages! :sparkles: 

You should add git as runtime dependency. Someone who plays this game to learn git might not have it installed already.

tested with:

```
[nix-shell:~/.cache/nixpkgs-review/pr-119642]$ nix-shell -p --pure

[nix-shell:~/.cache/nixpkgs-review/pr-119642]$ git
The program 'git' is not in your PATH. It is provided by several packages.
You can make it available in an ephemeral shell by typing one of the following:
  nix-shell -p git
  nix-shell -p git-doc
  nix-shell -p gitMinimal
  nix-shell -p gitSVN

[nix-shell:~/.cache/nixpkgs-review/pr-119642]$ results/oh-my-git/bin/oh-my-git
```

![Screenshot from 2021-04-18 05-17-58](https://user-images.githubusercontent.com/91113/115133047-739ece00-a005-11eb-899e-3a1946dab427.png)

Change looks otherwise good.

Builds and works. Even finds my previous savegame :)
