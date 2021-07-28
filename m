From: "wheelsandmetal" <wheelsandmetal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: init at 0.4.11
Date: Wed, 28 Jul 2021 12:53:02 +0000
Message-ID: <130776.rc678271529@nixpkgs.nixlore.dev>
In-Reply-To: <130776.rc674876031@nixpkgs.nixlore.dev>
References: <130776@nixpkgs.nixlore.dev> <130776.rc674876031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130776#discussion_r678271529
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

Ah thanks! Didn't know about this

While digging around in the cmake flags I found one that would use the system libs for breakpad, which is even better I guess!
