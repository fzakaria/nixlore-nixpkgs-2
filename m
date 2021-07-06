From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders.nix: nixpkgs-fmt
Date: Tue, 06 Jul 2021 14:32:12 +0000
Message-ID: <129392.rc664611195@nixpkgs.nixlore.dev>
In-Reply-To: <129392.rc664250722@nixpkgs.nixlore.dev>
References: <129392@nixpkgs.nixlore.dev> <129392.rc664250722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129392#discussion_r664611195
X-GitHub-Login: roberth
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

It's better to fix the formatter first. Without the fix, this PR does not achieve its goal.
