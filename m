From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agate: init at 2.3.0
Date: Fri, 05 Feb 2021 14:24:55 +0000
Message-ID: <111791.rc571002276@nixpkgs.nixlore.dev>
In-Reply-To: <111791.rc570978279@nixpkgs.nixlore.dev>
References: <111791@nixpkgs.nixlore.dev> <111791.rc570978279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111791#discussion_r571002276
X-GitHub-Login: 06kellyjac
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

Im only using the SRI hashes because thats what my nix version gives me and they seem to be backwards compatible
