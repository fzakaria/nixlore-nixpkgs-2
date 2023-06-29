From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.thorlabspm100: init at 1.2.2
Date: Thu, 29 Jun 2023 14:23:47 +0000
Message-ID: <240501.rc1246695505@nixpkgs.nixlore.dev>
In-Reply-To: <240501.rc1246382221@nixpkgs.nixlore.dev>
References: <240501@nixpkgs.nixlore.dev> <240501.rc1246382221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240501#discussion_r1246695505
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thorlabspm100/default.nix b/pkgs/development/python-modules/thorlabspm100/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +buildPythonPackage rec {
> +  version = "1.2.2";
> +  pname = "ThorlabsPM100";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "881cec8149b17c77d4af0097ee3fdb40eaeb618c876d49f1bc42c87611737967";

You can get the SRI hash with the following command.
`nix hash to-sri --type sha256 881cec8149b17c77d4af0097ee3fdb40eaeb618c876d49f1bc42c87611737967`
