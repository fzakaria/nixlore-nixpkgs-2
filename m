From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-companion: init at 2023.4,2023.460
Date: Sun, 14 Jan 2024 18:44:47 +0000
Message-ID: <242047.rc1451784087@nixpkgs.nixlore.dev>
In-Reply-To: <242047.patch.d7982f96785d@nixpkgs.nixlore.dev>
References: <242047@nixpkgs.nixlore.dev> <242047.patch.d7982f96785d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242047#discussion_r1451784087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/companion.nix b/pkgs/servers/home-assistant/companion.nix
> @@ -0,0 +1,35 @@
> [...]
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "home-assistant-companion";
> +  version = "2023.4-2023.460";
> +
> +  src = fetchurl {
> +    url = "https://github.com/home-assistant/iOS/releases/download/release%2F${lib.replaceStrings ["-"] ["%2F"] finalAttrs.version}/home-assistant-mac.zip";
> +    sha256 = "1byxpjg9b06anl1wv8kl4rdnzzzhiisfcv1fpm54r70wwlls194n";

```suggestion
    hash = "sha256-lqSgKeUcnExKvS5s5nSM8P9vWyZ0os0DtcqAlZ683a8=";
```
