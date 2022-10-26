From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etebase-server: add option withPostgres
Date: Wed, 26 Oct 2022 16:55:58 +0000
Message-ID: <196342.r1156953294@nixpkgs.nixlore.dev>
In-Reply-To: <196342@nixpkgs.nixlore.dev>
References: <196342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196342#pullrequestreview-1156953294
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Shouldn't we also have an option for the package instead of adding it only in the module?
It could be done in the same way as the `withLdap` option with the default being `true`.
