From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages.hahomematic: 2023.7.3 -> 2023.8.2
Date: Thu, 24 Aug 2023 00:33:54 +0000
Message-ID: <247885.c1690815385@nixpkgs.nixlore.dev>
In-Reply-To: <247885@nixpkgs.nixlore.dev>
References: <247885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247885#issuecomment-1690815385
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The latest version requires Python 3.11; can the `disabled` property be added?
2. Would it be possible to update to the latest version? It will fix the build on staging-next, since it updates setuptools and wheel in pyproject.toml.
3. As a favor, can you also add wheel to nativeBuildInputs?
