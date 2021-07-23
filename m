From: "wheelsandmetal" <wheelsandmetal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: init at 0.4.11
Date: Fri, 23 Jul 2021 08:57:42 +0000
Message-ID: <130776.rc675408869@nixpkgs.nixlore.dev>
In-Reply-To: <130776.rc674876031@nixpkgs.nixlore.dev>
References: <130776@nixpkgs.nixlore.dev> <130776.rc674876031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130776#discussion_r675408869
X-GitHub-Login: wheelsandmetal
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

Hey, not sure exactly what you mean by this?

Do you mean to get the src files from somewhere else? If so could you point me to an example?
