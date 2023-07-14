From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: fix typo about input argument `disabled`
Date: Fri, 14 Jul 2023 01:12:28 +0000
Message-ID: <243353.r1529425929@nixpkgs.nixlore.dev>
In-Reply-To: <243353@nixpkgs.nixlore.dev>
References: <243353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243353#pullrequestreview-1529425929
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for fixing these!

1. Can you delete the `disabled = !isPy3k` checks? We don't support Python 2 anymore when we manage packages in nixpkgs, so we can assume it doesn't exist.

2. With this rebuild count, it can directly target `master`.
