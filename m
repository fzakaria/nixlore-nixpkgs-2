From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prefetch-npm-deps: add retry
Date: Wed, 28 Jun 2023 16:38:09 +0000
Message-ID: <238452.c1611752493@nixpkgs.nixlore.dev>
In-Reply-To: <238452@nixpkgs.nixlore.dev>
References: <238452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238452#issuecomment-1611752493
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One more thing and this broadly looks okay for now: could you also make it `cargo clippy` clean and run `cargo fmt`?
>
> Thanks again!
>
> Edit: looks like clippy is concerned about the size of the `Result` return. You could switch it to `anyhow::Result<Response>` which should help that. Tbh though I kinda want to get rid of ureq, so I'm fine to just ignore that clippy nit until we redo it anyway

I'm not very familiar with rust, and don't know what `anyhow` really dose. So I just ignored it for now.
