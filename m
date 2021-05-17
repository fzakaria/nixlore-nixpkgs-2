From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 41.5.0.18815
Date: Mon, 17 May 2021 17:37:41 +0000
Message-ID: <122796.rc633727895@nixpkgs.nixlore.dev>
In-Reply-To: <122796.rc633726524@nixpkgs.nixlore.dev>
References: <122796@nixpkgs.nixlore.dev> <122796.rc633726524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122796#discussion_r633727895
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +, harfbuzz
> +}:
> +stdenv.mkDerivation {
> +  pname = "webex";
> +  version = "41.5.0.18815";
> +
> +  src = fetchurl {
> +    url = "https://binaries.webex.com/WebexDesktop-Ubuntu-Official-Package/Webex.deb";

Ohh thank you! I wasn't sure how to deal with that problem.
