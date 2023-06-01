From: "Vitahabtc3" <Vitahabtc3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: pkgs/top-level/config.nix
Date: Thu, 01 Jun 2023 10:09:14 +0000
Message-ID: <225922.c1571750502@nixpkgs.nixlore.dev>
In-Reply-To: <225922@nixpkgs.nixlore.dev>
References: <225922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225922#issuecomment-1571750502
X-GitHub-Login: Vitahabtc3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] First PR: "document" the existing ad hoc options (`cudaSupport`, `cudaCapabilities`, `cudaEnableForwardCompat`) by introducing proper entries in `pkgs/top-level/config.nix`
> - [ ] Second: consider moving them to a submodule (e.g. `config.cudaSupport` -> `config.cuda.enable`). Mark old options with `mkRenamedOptionModule`
> - [ ] Third: Introduce `config.mkl.enable`
> - [ ] Fourth: Consider adding `mkIf config.cuda.enable { mkl.enable = mkDefault true; }` to the module's `config`
> 
> Steps 2 and 4 may require consulting people familiar with where nixpkgs architecture is moving
> 
> 
> CC @ConnorBaker
