From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.5.1 -> 1.6.1
Date: Sat, 12 Aug 2023 04:34:18 +0000
Message-ID: <247249.r1574778831@nixpkgs.nixlore.dev>
In-Reply-To: <247249@nixpkgs.nixlore.dev>
References: <247249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247249#pullrequestreview-1574778831
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the number of rebuilds, can you try [the instructions here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging) and rebase this change onto the `staging` branch?

In particular, I find this part hidden in those instructions important:

> As an additional precautionary measure, you should temporarily mark the PR as draft for the duration of the operation. This reduces the probability of mass-pinging people.

so even if it doesn't work the first time, you can play around with it to get it right. (Apologies for including this if you already know how to do this.)
