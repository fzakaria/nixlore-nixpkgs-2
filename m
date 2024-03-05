From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vita3k: init at 2022-10-09
Date: Tue, 05 Mar 2024 23:45:34 +0000
Message-ID: <195556.c1979824783@nixpkgs.nixlore.dev>
In-Reply-To: <195556@nixpkgs.nixlore.dev>
References: <195556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195556#issuecomment-1979824783
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed compiling it but not without the `stdenv` on line 1 even though the derivation does use `clangStdenv`:
```console
       error: function 'anonymous lambda' called with unexpected argument 'stdenv'

       at /home/annaaurora/development/nixpkgs/pkgs/applications/emulators/vita3k/default.nix:1:1:

            1| { clangStdenv
             | ^
            2| , lib
```
