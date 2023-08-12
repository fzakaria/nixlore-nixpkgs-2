From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotab: patch out unnecessary "import pip" in setup.py
Date: Sat, 12 Aug 2023 07:45:57 +0000
Message-ID: <248601.c1675770815@nixpkgs.nixlore.dev>
In-Reply-To: <248601@nixpkgs.nixlore.dev>
References: <248601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248601#issuecomment-1675770815
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm honestly not sure. I do know that the sandbox is turned off by default on Darwin and is also off on Hydra, so that might be one of the reasons. Also, if someone only uses a stable channel, they might always be able to get it from the binary cache.
