From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dill: 0.3.1.1 -> 0.3.4
Date: Sat, 03 Jul 2021 14:34:44 +0000
Message-ID: <129023.c873416241@nixpkgs.nixlore.dev>
In-Reply-To: <129023@nixpkgs.nixlore.dev>
References: <129023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129023#issuecomment-873416241
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a bit of existing breakage on the darwin side makes it hard to fully test there. On NixOS x86_64 managed to build `dask`, `sparse`, `tokenizers`, `batchgenerators` for both python 3.8 & 3.9
