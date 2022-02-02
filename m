From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Wed, 02 Feb 2022 23:08:24 +0000
Message-ID: <142706.c1028442295@nixpkgs.nixlore.dev>
In-Reply-To: <142706@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#issuecomment-1028442295
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos/tests/all-tests.nix` needs to be updated when adding and removing tests.

The new tests were added to `all-tests.nix` in https://github.com/NixOS/nixpkgs/commit/fd6b95db2263e80269834e2508302de4aed025d7

Still need to remove the previous test:
https://github.com/NixOS/nixpkgs/blob/6c7fd66b5b60df3411a23b0df1de766d24df701d/nixos/tests/all-tests.nix#L240-L242
