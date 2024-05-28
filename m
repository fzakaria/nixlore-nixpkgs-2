From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: yacy - distributed search engine
Date: Tue, 28 May 2024 23:32:53 +0000
Message-ID: <124254.c2136265972@nixpkgs.nixlore.dev>
In-Reply-To: <124254@nixpkgs.nixlore.dev>
References: <124254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124254#issuecomment-2136265972
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jmikedupont2 I created an updated version based off milahu's derivation. You can install it as a standard NUR package (`nur.repos.spitzeqc.yacy`), or as a service
> 
> ```
> let
>   nur-no-pkgs = import (builtins.fetchTarball "https://github.com/nix-community/NUR/archive/master.tar.gz") {};
> in
> {
>   imports = [ nur-no-pkgs.repos.spitzeqc.modules.yacy ];
>   services.yacy.enable = true;
> }
> ```

hmm do we wanna upstream this?
