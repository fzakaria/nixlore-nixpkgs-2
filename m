From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (request for new functionality) nixos-rebuild switch not found duplicated packages in /etc/nixos/configuration.nix during build.
Date: Tue, 16 May 2023 14:12:31 +0000
Message-ID: <229887.c1549759873@nixpkgs.nixlore.dev>
In-Reply-To: <229887@nixpkgs.nixlore.dev>
References: <229887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229887#issuecomment-1549759873
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't see what the problem is. You could very easily imagine a situation where 2 nixos modules add a certain package to the global environment because they both depend on it but without having a direct dependency. It doesn't cause any problems and of course the package is only installed once anyway, so there is no harm.
