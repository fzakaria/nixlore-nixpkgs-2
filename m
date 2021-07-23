From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sentry-native: init at 0.4.11
Date: Fri, 23 Jul 2021 15:49:16 +0000
Message-ID: <130776.rc675666276@nixpkgs.nixlore.dev>
In-Reply-To: <130776.patch.ec6c669d5ee5@nixpkgs.nixlore.dev>
References: <130776@nixpkgs.nixlore.dev> <130776.patch.ec6c669d5ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130776#discussion_r675666276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sentry-native/default.nix b/pkgs/development/libraries/sentry-native/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sentry-native";
> +  version = "0.4.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "getsentry";
> +    repo = "sentry-native";
> +    rev = "${version}";

```suggestion
    rev = version;
```
