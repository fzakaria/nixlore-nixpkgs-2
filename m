From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Breaking glibc changes cause crashes due to impurities
Date: Fri, 01 Jan 2021 06:30:22 +0000
Message-ID: <95808.c753270331@nixpkgs.nixlore.dev>
In-Reply-To: <95808@nixpkgs.nixlore.dev>
References: <95808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95808#issuecomment-753270331
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm not sure this is the right place to post this
but i've not been able to develop a rust firmware project of mine for a while
`-glibc-2.31/lib/libc.so.6: version 'GLIBC_2.32' not found`

i've got a minimal reproduction set up here, just run `nix-shell --command 'cargo build'`
https://gitlab.com/evils/rust-glibc-test
