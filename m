From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer: requires cargo in path to work properly
Date: Mon, 14 Sep 2020 11:28:39 +0000
Message-ID: <97926.c691992769@nixpkgs.nixlore.dev>
In-Reply-To: <97926@nixpkgs.nixlore.dev>
References: <97926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97926#issuecomment-691992769
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rust-analyzer` is packaged to use cargo from PATH intentionally (which is also the default behavior), since users usually have `rustup` or `<mozilla-overlay>` for more up-to-date and/or customized rust toolchains, instead of locked `cargo` from nixpkgs itself.

For the error message, it seems to be already fixed by #97444. I think it's clear enough:

https://user-images.githubusercontent.com/14816024/93079137-3c0e2300-f6be-11ea-8436-9fab59fcfc6b.png
