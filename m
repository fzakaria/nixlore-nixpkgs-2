From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maestro: 1.18.2 -> 1.18.3
Date: Wed, 04 Jan 2023 14:16:12 +0000
Message-ID: <208975.rc1061526045@nixpkgs.nixlore.dev>
In-Reply-To: <208975.patch.1bdcdba0baaa@nixpkgs.nixlore.dev>
References: <208975@nixpkgs.nixlore.dev> <208975.patch.1bdcdba0baaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208975#discussion_r1061526045
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ktlint/default.nix b/pkgs/development/tools/ktlint/default.nix
> @@ -26,6 +26,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://ktlint.github.io/";
>      license = licenses.mit;
>      platforms = jre_headless.meta.platforms;
> +    changelog = "https://github.com/mobile-dev-inc/maestro/blob/main/CHANGELOG.md";

Maybe you are adding this to the wrong package?
