From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oberon-risc-emu: init at 2020-08-18
Date: Thu, 07 Jan 2021 20:19:31 +0000
Message-ID: <100042.rc553566427@nixpkgs.nixlore.dev>
In-Reply-To: <100042.patch.bf9162382878@nixpkgs.nixlore.dev>
References: <100042@nixpkgs.nixlore.dev> <100042.patch.bf9162382878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100042#discussion_r553566427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/oberon-risc-emu/default.nix b/pkgs/misc/emulators/oberon-risc-emu/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "pdewacht";
> +    repo = "oberon-risc-emu";
> +    rev = "26c8ac5737c71811803c87ad51f1f0d6e62e71fe";
> +    sha256 = "1iriix3cfcpbkjb5xjb4ysh592xppgprwzp3b6qhwcx44g7kdvxq";
> +  };
> +

```suggestion
  src = fetchFromGitHub {
    owner = "pdewacht";
    repo = "oberon-risc-emu";
    rev = "26c8ac5737c71811803c87ad51f1f0d6e62e71fe";
    sha256 = "1iriix3cfcpbkjb5xjb4ysh592xppgprwzp3b6qhwcx44g7kdvxq";
  };

  buildInputs = [ SDL2 ];

```
