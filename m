From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustPlatform.buildRustPackage: add cargo-nextest support
Date: Mon, 28 Nov 2022 23:30:41 +0000
Message-ID: <203520.rc1034155279@nixpkgs.nixlore.dev>
In-Reply-To: <203520.rc1034148557@nixpkgs.nixlore.dev>
References: <203520@nixpkgs.nixlore.dev> <203520.rc1034148557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203520#discussion_r1034155279
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -331,6 +331,20 @@ rustPlatform.buildRustPackage {
>  }
>  ```
>  
> +#### Using `cargo-nextest` {#using-cargo-nextest}
> +
> +Tests can be ran with [cargo-nextest](https://github.com/nextest-rs/nextest)

thanks, fixed the typo
