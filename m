From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright-driver: init at 1.30.1
Date: Wed, 12 Apr 2023 20:18:48 +0000
Message-ID: <223382.rc1164608074@nixpkgs.nixlore.dev>
In-Reply-To: <223382.rc1162504789@nixpkgs.nixlore.dev>
References: <223382@nixpkgs.nixlore.dev> <223382.rc1162504789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223382#discussion_r1164608074
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
> @@ -0,0 +1,140 @@
> [...]
> +    + lib.optionalString (!withFirefox && withChromium) "-chromium")
> +  {
> +    nativeBuildInputs = [
> +      makeWrapper
> +      jq
> +    ];
> +  } (''
> +    BROWSERS_JSON=${driver}/package/browsers.json

this was just copy/pasted from the current derivation
