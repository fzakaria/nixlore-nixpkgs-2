From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker: 0.15.3 -> 0.15.5
Date: Thu, 20 Oct 2022 02:29:09 +0000
Message-ID: <196616.rc1000083564@nixpkgs.nixlore.dev>
In-Reply-To: <196616.rc998860791@nixpkgs.nixlore.dev>
References: <196616@nixpkgs.nixlore.dev> <196616.rc998860791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196616#discussion_r1000083564
X-GitHub-Login: techknowlogick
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

ah yup, you're right. sorry I had assumed incorrectly. I've just added it back in.
