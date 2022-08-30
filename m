From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solc: init at 0.8.11
Date: Tue, 30 Aug 2022 17:54:49 +0000
Message-ID: <188987.rc958775096@nixpkgs.nixlore.dev>
In-Reply-To: <188987.patch.587711f4a4d6@nixpkgs.nixlore.dev>
References: <188987@nixpkgs.nixlore.dev> <188987.patch.587711f4a4d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188987#discussion_r958775096
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
> @@ -43,89 +45,111 @@ let
>    };
>  
>    pname = "solc";
> -  version = "0.8.13";
>    meta = with lib; {
>      description = "Compiler for Ethereum smart contract language Solidity";
>      homepage = "https://github.com/ethereum/solidity";
>      license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
