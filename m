From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodejs: switch from 14.x to 16.x to keep up with the lts release
Date: Thu, 30 Dec 2021 19:31:58 +0000
Message-ID: <142915.c1003156198@nixpkgs.nixlore.dev>
In-Reply-To: <142915@nixpkgs.nixlore.dev>
References: <142915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142915#issuecomment-1003156198
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the latest version of node2nix supports node 16 (version 1.10). There is a current PR to regenerate and test nodePackages https://github.com/NixOS/nixpkgs/pull/146440 (still WIP).
Since it was impossible to test all the packages, if I remember correctly nodePackages were tested. We indeed missed elmPackages indeed.
I personally use 
```
      nodePackages.prettier
      nodePackages.pnpm
      nodePackages.node2nix
      nodePackages.npm-check-updates
      nodePackages.svelte-language-server
      nodePackages.yarn
```
and those work like a charm.
