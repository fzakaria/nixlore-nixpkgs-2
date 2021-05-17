From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at 41.5.0.18815
Date: Mon, 17 May 2021 17:35:36 +0000
Message-ID: <122796.rc633726524@nixpkgs.nixlore.dev>
In-Reply-To: <122796.patch.166b6592f372@nixpkgs.nixlore.dev>
References: <122796@nixpkgs.nixlore.dev> <122796.patch.166b6592f372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122796#discussion_r633726524
X-GitHub-Login: SuperSandro2000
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

That needs to be uploaded to web.archive.org or it will break when they update the file.
