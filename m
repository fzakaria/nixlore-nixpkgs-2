From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2022-08-01 -> 2022-08-22
Date: Tue, 23 Aug 2022 20:23:31 +0000
Message-ID: <187989.r1082794308@nixpkgs.nixlore.dev>
In-Reply-To: <187989@nixpkgs.nixlore.dev>
References: <187989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187989#pullrequestreview-1082794308
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Mostly LGTM.

There is a new binary output `rust-analyzer-proc-macro-srv`. We should replace `buildAndTestSubdir` with `cargoBuildFlags = [ "--package" "rust-analyzer" "--package" "proc-macro-srv-cli" ]`.
