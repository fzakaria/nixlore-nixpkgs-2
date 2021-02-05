From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agate: init at 2.3.0
Date: Fri, 05 Feb 2021 14:21:18 +0000
Message-ID: <111791.rc570999919@nixpkgs.nixlore.dev>
In-Reply-To: <111791.rc570978279@nixpkgs.nixlore.dev>
References: <111791@nixpkgs.nixlore.dev> <111791.rc570978279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111791#discussion_r570999919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "agate";
> +  version = "2.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mbrubeck";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-rwoEZnxh0x+xaggJuoeSjE1ctF43ChW5awcDJyoWioA=";

SRI hashes technically should use hash but older nix versions do not support it. Right now it is whatever and will maybe change in the future.
