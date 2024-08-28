From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Wed, 28 Aug 2024 16:29:16 +0000
Message-ID: <245379.c2315797005@nixpkgs.nixlore.dev>
In-Reply-To: <245379@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#issuecomment-2315797005
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we always build with clang, and then just move qdoc to the devtools output? 

May introduce unnecessary run-time dependencies for some applications [eg.](https://github.com/NixOS/nixpkgs/issues/239487),
Even if move qdoc to the devtools , lupdate will still depend on libclang because the clang-based C++ parser is enabled.
