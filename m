From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libreoffice-7.5.4.1 keeps failing with unstable
Date: Sat, 29 Jul 2023 17:12:54 +0000
Message-ID: <245994.c1656792113@nixpkgs.nixlore.dev>
In-Reply-To: <245994@nixpkgs.nixlore.dev>
References: <245994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245994#issuecomment-1656792113
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did `nix flake update` and it did update (at least it said it did). How do I make sure it's pulling the very latest nixpkgs rev? I ran the command again and ~currently it's downloading the `https://github.com/nixos/nixpkgs/archive/2a9d660ff0f` archive of nixpkgs.~ it just finished updating with this as the results

```
warning: updating lock file '/home/novaviper/Desktop/nix-config/flake.lock':
• Updated input 'firefox-addons':
    'gitlab:rycee/nur-expressions/f7b4898e8ebc929025081243868121b4e34e4203?dir=pkgs/firefox-addons' (2023-07-29)
  → 'gitlab:rycee/nur-expressions/59abcd803dcffcf62a526e144c8ad102bfd7c2c2?dir=pkgs/firefox-addons' (2023-07-29)
• Updated input 'hardware':
    'github:nixos/nixos-hardware/44bc025007e5fcc10dbc3d9f96dcbf06fc0e8c1c' (2023-07-11)
  → 'github:nixos/nixos-hardware/ba9650b14e83b365fb9e731f7d7c803f22d2aecf' (2023-07-24)
• Updated input 'home-manager':
    'github:nix-community/home-manager/e42fb59768f0305085abde0dd27ab5e0cc15420c' (2023-07-12)
  → 'github:nix-community/home-manager/5c23226768abd3402636f4d3c65aea8450997102' (2023-07-29)
• Updated input 'nixpkgs':
    'github:nixos/nixpkgs/2de8efefb6ce7f5e4e75bdf57376a96555986841' (2023-07-12)
  → 'github:nixos/nixpkgs/2a9d660ff0f7ffde9d73be328ee6e6f10ef66b28' (2023-07-28)
• Updated input 'sops-nix':
    'github:Mic92/sops-nix/88b964df6981e4844c07be8c192aa6bdca768a10' (2023-07-12)
  → 'github:Mic92/sops-nix/c36df4fe4bf4bb87759b1891cab21e7a05219500' (2023-07-24)

```
