From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zonemaster-cli: init at 4.0.1
Date: Wed, 17 Aug 2022 16:09:45 +0000
Message-ID: <187052.c1218224832@nixpkgs.nixlore.dev>
In-Reply-To: <187052@nixpkgs.nixlore.dev>
References: <187052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187052#issuecomment-1218224832
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would make more sense to add a `perlPackages.ZonemasterCLI` to `perl-packages.nix`, and then reference `zonemaster-cli = perlPackages.ZonemasterCLI` from `all-packages.nix`:
> 
> * It's follows the convention used by other cli tools that are served as CPAN modules like `ack`, `exiftool`, etc.
> * Updates will be easier to handle since most CPAN modules are in `perl-packages.nix`

Updated to work this way. Thanks for pointing it out!
