From: "harry75369" <harry75369@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang fails to build a shared library with atomics on linux
Date: Sun, 17 Sep 2023 10:38:09 +0000
Message-ID: <91285.c1722447530@nixpkgs.nixlore.dev>
In-Reply-To: <91285@nixpkgs.nixlore.dev>
References: <91285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91285#issuecomment-1722447530
X-GitHub-Login: harry75369
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After more digging, the whole facts are summarized here:

1. This issue was found in Jun 22, 2020.
2. This issue could be fixed with https://github.com/NixOS/nixpkgs/pull/133512 in Aug 11, 2021, but this PR is ignored for over one year.
3. Another PR https://github.com/NixOS/nixpkgs/pull/192459 was made in Sep 22, 2022 to accelerate the fixing, and was soon approved one day later.
4. As of today, Sep 17, 2023, this fix is still not merged into any stable branches of nixpkgs, and is only available in the following branches:
    - haskell-updates
    - master
    - nixos-unstable
    - nixos-unstable-small
    - nixpkgs-unstable
    - phpbench/init-at-1-2-14
    - phpdocumentor/init-at-3.4.1
    - python-updates
    - revert-255173-patch-1
    - robo/init-at-4-0-4
    - staging
    - staging-next
 
which is in 12 branches out of total 584 branches. So it is really hard for a new comer like me to figure out which nixpkgs version I should use. And this is really a very bad impression of the whole nix community.

This 2020-year issue wasted me more than three days to figure out in 2023. Very disappointed, indeed.
