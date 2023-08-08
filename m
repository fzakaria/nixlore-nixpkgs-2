From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytest-examples: 0.0.9 -> 0.0.10
Date: Tue, 08 Aug 2023 18:40:42 +0000
Message-ID: <247878.r1567921156@nixpkgs.nixlore.dev>
In-Reply-To: <247878@nixpkgs.nixlore.dev>
References: <247878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247878#pullrequestreview-1567921156
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Despite what nixpkgs-review says, I have only four failures locally:

1. python3.pkgs.pydantic-core (darwin issue, to be fixed in https://github.com/NixOS/nixpkgs/pull/247964)
2. python3.pkgs.watchfiles (sandbox darwin issue, to be fixed in https://github.com/NixOS/nixpkgs/pull/247965)
3. python3.pkgs.xsdata (unrelated failure, to be fixed in https://github.com/NixOS/nixpkgs/pull/247983)
4. dmarc-metrics-exporter (unknown at the moment but looks unrelated)

Reviewed-by: tjni <tjni@users.noreply.github.com>
