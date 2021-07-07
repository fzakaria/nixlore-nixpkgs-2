From: "khrj" <khrj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nat: init at 2.1.14
Date: Wed, 07 Jul 2021 14:31:19 +0000
Message-ID: <129535.r701084581@nixpkgs.nixlore.dev>
In-Reply-To: <129535@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535#pullrequestreview-701084581
X-GitHub-Login: khrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

- `maintainer-list.nix` is alphabetically sorted
- `all-packages.nix` is sorted first by category, then alphabetically
```
/* The top-level package collection of nixpkgs.
 * It is sorted by categories corresponding to the folder names
 * in the /pkgs folder. Inside the categories packages are roughly
 * sorted by alphabet, but strict sorting has been long lost due
 * to merges. Please use the full-text search of your editor. ;)
 * Hint: ### starts category names.
 */
```
