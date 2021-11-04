From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docs: improve Rust language guide
Date: Thu, 04 Nov 2021 13:20:59 +0000
Message-ID: <141288.rc742826789@nixpkgs.nixlore.dev>
In-Reply-To: <141288.rc741507532@nixpkgs.nixlore.dev>
References: <141288@nixpkgs.nixlore.dev> <141288.rc741507532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141288#discussion_r742826789
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -912,6 +912,48 @@ You can try this out by:
> [...]
> +  ];
> +};
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "ripgrep";
> +  version = "12.1.1";
> +  nativeBuildInputs = [
> +    rust-bin.stable.latest.minimal

ah, I see what you are saying. Thanks for clarifying!

> Actually, I just had time to test this on a project I was doing, and it is working like a charm. No more concerns from me.

Oh, nice thanks! Curious, how did you test it? Wanted to compare with what I was doing for added learning 😄 .
