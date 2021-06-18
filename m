From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix creating ./result symlink for flakes
Date: Fri, 18 Jun 2021 06:44:38 +0000
Message-ID: <123720.c863799211@nixpkgs.nixlore.dev>
In-Reply-To: <123720@nixpkgs.nixlore.dev>
References: <123720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123720#issuecomment-863799211
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry. I misread GitHub notifications and thought that this change was not merged because it was missing review and so I thought about helping with that.

Thank you for merging it. It definitely fixes my workflow:
```sh
nixos-rebuild build && nvd diff ~nix-now result
```
after inspecting changes
```sh
sudo ./result/bin/switch-to-configuration switch
```
