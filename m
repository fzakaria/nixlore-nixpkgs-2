From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python: don't use keep for hooks, so they will be spliced
Date: Wed, 26 Jul 2023 19:28:21 +0000
Message-ID: <228139.c1652367908@nixpkgs.nixlore.dev>
In-Reply-To: <228139@nixpkgs.nixlore.dev>
References: <228139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228139#issuecomment-1652367908
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.cryptography` cross will be fixed by https://github.com/NixOS/nixpkgs/pull/212795, so not a regression

the other 3 build on https://github.com/NixOS/nixpkgs/pull/245475 so i'm going to merge that pr
