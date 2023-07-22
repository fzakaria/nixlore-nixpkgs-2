From: "eopb" <eopb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-generate-config: Add help message when `btrfs subvol` fails for non root user
Date: Sat, 22 Jul 2023 12:47:31 +0000
Message-ID: <244826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244826
X-GitHub-Login: eopb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

When I first tried running `nixos-generate-config` on my NixOS install I bumped into this error. I did not think to try as root so I decided to Google the issue.

It seems that I wasn't the only one unsure of how to fix it. There was a post on reddit asking my question. https://www.reddit.com/r/NixOS/comments/yv44zx/comment/iwr7n85/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button

I hope that this improved error will reduce potential confusion.


###### Things done

N/A: this is not a change to a package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244826
base-commit: 99d35f1630062af5d59f8e08830e076512c6a173
