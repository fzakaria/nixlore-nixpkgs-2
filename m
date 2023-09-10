From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows: Fix pkgs/by-name checks not running for non-committers
Date: Sun, 10 Sep 2023 10:57:35 +0000
Message-ID: <254371.c1712782349@nixpkgs.nixlore.dev>
In-Reply-To: <254371@nixpkgs.nixlore.dev>
References: <254371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254371#issuecomment-1712782349
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's likely that it isn't related to `permissions`, should be using `pull_request_target`.

https://github.com/NixOS/nixpkgs/blob/78058d810644f5ed276804ce7ea9e82d92bee293/.github/workflows/editorconfig.yml#L5-L7

Checkout would need to be updated as well.
https://github.com/NixOS/nixpkgs/blob/78058d810644f5ed276804ce7ea9e82d92bee293/.github/workflows/editorconfig.yml#L27-L30
