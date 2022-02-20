From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] survex: 1.2.44 -> 1.4.1
Date: Sun, 20 Feb 2022 18:17:51 +0000
Message-ID: <160899.r888069658@nixpkgs.nixlore.dev>
In-Reply-To: <160899@nixpkgs.nixlore.dev>
References: <160899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160899#pullrequestreview-888069658
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@goatchurchprime should test that this program works as expected.

Anyone else who wants to test can run `nix build github:c0bw3b/nixpkgs/pkg/survex#survex` and see Survex 1.4.1 in `./result`

```
user: matthew swordfish in ~ took 9s 
❯ nix build github:c0bw3b/nixpkgs/pkg/survex#survex
user: matthew swordfish in ~ 
❯ ls result/bin/
3dtopos  aven  cavern  diffpos  dump3d  extend  sorterr  survexport
```
