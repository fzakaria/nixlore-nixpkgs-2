From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Doc -> Languages & Frameworks -> Rust: Update
Date: Tue, 11 Aug 2020 11:16:31 +0000
Message-ID: <95165.rc468504465@nixpkgs.nixlore.dev>
In-Reply-To: <95165.rc468480462@nixpkgs.nixlore.dev>
References: <95165@nixpkgs.nixlore.dev> <95165.rc468480462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95165#discussion_r468504465
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -477,7 +485,29 @@ in the `~/.config/nixpkgs/overlays` directory.
> [...]
> +```
> +
> +Note that this will fetch the latest overlay version when rebuilding your system.
> +
> +### Rust overlay usage
> +
> +The overlay contains different versions of the rust toolchain,
> +such as attribute sets `latest.rustChannels.stable`, `latest.rustChannels.nightly`, and a function `(rustChannelOf { date = "2018-04-11"; channel = "nightly"; })`.

Yes, I didn't talk about `shell.nix` since I'm not using it. I can add some information if you can check it.
