From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: init at 0.4.11
Date: Thu, 22 Jul 2021 14:49:58 +0000
Message-ID: <130776.rc674876031@nixpkgs.nixlore.dev>
In-Reply-To: <130776.patch.ec6c669d5ee5@nixpkgs.nixlore.dev>
References: <130776@nixpkgs.nixlore.dev> <130776.patch.ec6c669d5ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130776#discussion_r674876031
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sentry-native/default.nix b/pkgs/development/libraries/sentry-native/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.4.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "getsentry";
> +    repo = "sentry-native";
> +    rev = "${version}";
> +    sha256 = "sha256-RmCFpqm82lTh1AHxfTQRsnxTGOw3JowECiLo3pc0/rE=";
> +    fetchSubmodules = true;

Please devendor the libs.
