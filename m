From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sea-orm-cli: init at 0.9.1
Date: Thu, 03 Nov 2022 15:12:50 +0000
Message-ID: <183971.c1302261507@nixpkgs.nixlore.dev>
In-Reply-To: <183971@nixpkgs.nixlore.dev>
References: <183971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183971#issuecomment-1302261507
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lelgenio It looks like `cargo build` builds two executables, `sea` and `sea-orm-cli`, from two identical files: [`main.rs`](https://github.com/SeaQL/sea-orm/blob/master/sea-orm-cli/src/bin/main.rs) and [`sea.rs`](https://github.com/SeaQL/sea-orm/blob/master/sea-orm-cli/src/bin/sea.rs). The [docs](https://www.sea-ql.org/SeaORM/docs/generate-entity/sea-orm-cli/) use `sea-orm-cli` so I went with that.
