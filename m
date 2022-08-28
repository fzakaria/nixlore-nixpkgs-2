From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped: install gcc LTO plugin
Date: Sun, 28 Aug 2022 06:46:49 +0000
Message-ID: <188544.c1229392764@nixpkgs.nixlore.dev>
In-Reply-To: <188544@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544#issuecomment-1229392764
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed `bootstrapTools` (and cross-`bootstrapTools`) building by removing LTO plugin link as otherwise it leaks out reference to boot gcc.
