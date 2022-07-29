From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openseachest: 21.06.21 -> 22.07
Date: Fri, 29 Jul 2022 15:00:57 +0000
Message-ID: <183692.c1199472411@nixpkgs.nixlore.dev>
In-Reply-To: <183692@nixpkgs.nixlore.dev>
References: <183692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183692#issuecomment-1199472411
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
# nix --experimental-features 'nix-command flakes' shell 'github:NixOS/nixpkgs?rev=c7afad7e368a3f68129f6ca8eb37790e9ef9f74e#openseachest'
# openSeaChest_Info -d /dev/sda -i | grep 'Drive Capacity'
        Drive Capacity (TB/TiB): 8.00/7.28
        Native Drive Capacity (TB/TiB): 8.00/7.28
```
