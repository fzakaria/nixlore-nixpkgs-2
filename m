From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.nix: nixpkgs-fmt
Date: Tue, 06 Jul 2021 05:43:45 +0000
Message-ID: <129392.rc664250722@nixpkgs.nixlore.dev>
In-Reply-To: <129392.patch.26de0b240a61@nixpkgs.nixlore.dev>
References: <129392@nixpkgs.nixlore.dev> <129392.patch.26de0b240a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129392#discussion_r664250722
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -572,49 +576,51 @@ rec {
> [...]
> -   * passthru.tests.version = testVersion {
> -   *   package = key;
> -   *   command = "KeY --help";
> -   *   # Wrong '2.5' version in the code. Drop on next version.
> -   *   version = "2.5";
> -   * };
> -   */
> +    *

Not sure if all these block comment indentations are an improvement.
