From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jetbrains-rust-rover: init at 232.9921.46(EAP)
Date: Sat, 16 Sep 2023 19:01:32 +0000
Message-ID: <255283.c1722294758@nixpkgs.nixlore.dev>
In-Reply-To: <255283@nixpkgs.nixlore.dev>
References: <255283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255283#issuecomment-1722294758
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests fail with
> 
> ```
> error: output '/nix/store/sc2l88n75cdp5z8z793vqsw5c2pg4jjk-rust-rover-with-plugins-2023.2' is not allowed to refer to the following paths:
>          /nix/store/lfi2c75d0pvar3c13jdi5sxy1nl3ycpn-rust-rover-2023.2
> ```

turns out this is an error with plugin system/original build system and the ides have had incorrectly linked binaries for a while
