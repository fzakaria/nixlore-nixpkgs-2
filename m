From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages: fix typo about input argument `disabled`
Date: Wed, 18 Oct 2023 18:21:41 +0000
Message-ID: <243353.c1769092654@nixpkgs.nixlore.dev>
In-Reply-To: <243353@nixpkgs.nixlore.dev>
References: <243353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243353#issuecomment-1769092654
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Can you delete the disabled = !isPy3k checks? We don't support Python 2 anymore when we manage packages in nixpkgs, so we can assume it doesn't exist.

BTW, `isPy3k` may still be relevant for https://github.com/cachix/nixpkgs-python people.
