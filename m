From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker: 0.15.3 -> 0.15.5
Date: Wed, 19 Oct 2022 01:41:04 +0000
Message-ID: <196616.rc998860791@nixpkgs.nixlore.dev>
In-Reply-To: <196616@nixpkgs.nixlore.dev>
References: <196616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196616#discussion_r998860791
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/cli.nix b/pkgs/development/tools/continuous-integration/woodpecker/cli.nix
> @@ -7,16 +7,6 @@ buildGoModule {
> [...]
> -  patches = [
> -    # Fixes https://github.com/NixOS/nixpkgs/issues/184875, until a new version
> -    # is released.
> -    (fetchpatch {
> -      name = "display-system-ca-error-only-if-there-is-an-error.patch";
> -      url = "https://github.com/woodpecker-ci/woodpecker/commit/1fb800329488de74c9db7cfc5dc43fb5a4efbad8.patch";
> -      sha256 = "sha256-wKI/7PhbxsAD/qrl4nnkHyyQhQcvGlySysnxytGJzfU=";
> -    })

Is this part of 0.15.5? The backport PR is at https://github.com/woodpecker-ci/woodpecker/pull/1286 which sets the milestone 0.15.6
