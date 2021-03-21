From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flutter 1.22.4 -> 2.0.3, dart 2.10.5 -> 2.12.2
Date: Sun, 21 Mar 2021 16:46:29 +0000
Message-ID: <117116.rc598306439@nixpkgs.nixlore.dev>
In-Reply-To: <117116.rc598305021@nixpkgs.nixlore.dev>
References: <117116@nixpkgs.nixlore.dev> <117116.rc598305021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117116#discussion_r598306439
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -11,24 +11,24 @@
> [...]
> -    version = "2.10.5";
> +    version = "2.12.2";
>    in
>    {
>      "${version}-x86_64-darwin" = fetchurl {
>        url = "${base}/stable/release/${version}/sdk/dartsdk-macos-${x86_64}-release.zip";
> -      sha256 = "1vb2m25w6v901id9syan9q69fa60sxxd7qpyzq21fn5dpah0g99i";
> +      sha256 = "0000000000000000000000000000000000000000000000000000";

Yeah, you need to download each of the files using `nix-prefetch-url <url>`.

It would be nice to have an auto-update script to do this.
