From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 23:25:23 +0000
Message-ID: <211615.rc1103367180@nixpkgs.nixlore.dev>
In-Reply-To: <211615.rc1103304776@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.rc1103304776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103367180
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl/default.nix b/pkgs/applications/printing/pappl/default.nix
> @@ -63,9 +57,13 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      description = "C-based framework/library for developing CUPS Printer Applications";
> -    homepage = "https://github.com/michaelrsweet/pappl";
> +    homepage = "https://www.msweet.org/pappl";
> +    changelog = [
> +      "https://github.com/michaelrsweet/pappl/releases/tag/v${version}"
> +      "https://www.msweet.org/blog/2022-12-30-pappl-1.3.1.html"
> +    ];

`meta.changelog` can be a list: https://nixos.org/manual/nixpkgs/stable/#var-meta-changelog

But I see your point, I'll remove the second entry
