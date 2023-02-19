From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] systemd: optional dependencies
Date: Sun, 19 Feb 2023 21:55:48 +0000
Message-ID: <217064.c1436107067@nixpkgs.nixlore.dev>
In-Reply-To: <217064@nixpkgs.nixlore.dev>
References: <217064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217064#issuecomment-1436107067
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR! This unfortunately didn't target `staging`, but the `master` branch, but due to the number of rebuilds the PR needs to target `staging`. 

Changing the base branch to `staging` via the GH interface mass-subscribes many people, so please follow the instructions for https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging and retarget `staging` (or simply close, rebase locally, and open a new PR targeting staging).
