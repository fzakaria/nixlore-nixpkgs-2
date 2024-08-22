From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-pets: init
Date: Thu, 22 Aug 2024 13:09:15 +0000
Message-ID: <260055.c2304633132@nixpkgs.nixlore.dev>
In-Reply-To: <260055@nixpkgs.nixlore.dev>
References: <260055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260055#issuecomment-2304633132
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please ask for a review from someone related to the Vim ecosystem.

I am willing to review

---

Please, drop the last 3 commits and include changes only related to this plugin:

```nix
  # generated.nix
  vim-pets = buildVimPlugin {
    pname = "vim-pets";
    version = "2024-07-26";
    src = fetchFromGitHub {
      owner = "MeF0504";
      repo = "vim-pets";
      rev = "17d33f160c8fd3fb6492e7cd76f397ddaa26ad8d";
      sha256 = "0zn6kf088kqfdf5y0x6sd8rr3skrjwppsdfxmf044qk1h07lcgcc";
    };
    meta.homepage = "https://github.com/MeF0504/vim-pets/";
  };
```
