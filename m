From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agate: init at 2.3.0
Date: Fri, 05 Feb 2021 14:15:39 +0000
Message-ID: <111791.rc570995992@nixpkgs.nixlore.dev>
In-Reply-To: <111791.rc570978279@nixpkgs.nixlore.dev>
References: <111791@nixpkgs.nixlore.dev> <111791.rc570978279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111791#discussion_r570995992
X-GitHub-Login: sikmir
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

Both variants work, but since you are already using SRI hash (`sha256-...`), why not using `hash` instead of legacy `sha256`.
