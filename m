From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse: errors while starting up on aarch64
Date: Sun, 30 Jul 2023 18:19:20 +0000
Message-ID: <245024.c1657235398@nixpkgs.nixlore.dev>
In-Reply-To: <245024@nixpkgs.nixlore.dev>
References: <245024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245024#issuecomment-1657235398
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I tried reproducing this with the exact same version of clickhouse (`/nix/store/pzniwawqr4hhw5ia155zhbniq18kkjfl-clickhouse-23.3.5.9` from nixpkgs commit af8279f65fe) also on aarch64-linux, but I was able to start up a server, create a MergeTree table, insert some data and query it.
