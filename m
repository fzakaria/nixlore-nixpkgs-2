From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.13.1
Date: Thu, 12 Aug 2021 21:12:34 +0000
Message-ID: <133672.rc688088352@nixpkgs.nixlore.dev>
In-Reply-To: <133672.patch.4339ebcc8550@nixpkgs.nixlore.dev>
References: <133672@nixpkgs.nixlore.dev> <133672.patch.4339ebcc8550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133672#discussion_r688088352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/playwright/default.nix b/pkgs/development/web/playwright/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  version = "1.13.1";
> +  pname = "playwright";
> +
> +  src = fetchurl {
> +    url = "https://playwright.azureedge.net/builds/chromium/${chromium-rev}/chromium-linux.zip";

Is this a chromium binary? If so we should use the one from nixpkgs.
