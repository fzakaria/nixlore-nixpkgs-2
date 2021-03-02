From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fish: 3.1.2 -> 3.2.0
Date: Tue, 02 Mar 2021 09:33:59 +0000
Message-ID: <113932.c788766500@nixpkgs.nixlore.dev>
In-Reply-To: <113932@nixpkgs.nixlore.dev>
References: <113932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113932#issuecomment-788766500
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be related to this line from the manual: "nix-env recursively installs all packages listed in this file when you install a package that has it." (from the Perl section, admittedly) -- back when nix-env was actively encouraged, this would ensure a working fish, maybe?

That would be `propagatedEnvPackages`.
