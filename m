From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.timeout-decorator: 0.4.1 -> 0.5.0
Date: Wed, 25 Nov 2020 22:21:01 +0000
Message-ID: <104922.c733971266@nixpkgs.nixlore.dev>
In-Reply-To: <104922@nixpkgs.nixlore.dev>
References: <104922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104922#issuecomment-733971266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 104922` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.transformers

  4 packages built:

- python27Packages.timeout-decorator
- python37Packages.timeout-decorator
- python37Packages.transformers
- python38Packages.timeout-decorator

Transformers fails to build because ``tokenizers`` fails. Unrelated.
