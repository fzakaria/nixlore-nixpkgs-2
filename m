From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.hercules-ci-agent: nixPackage 2.14 -> 2.16, haskellPackages.{cachix,hercules-ci-agent}: fix build
Date: Fri, 07 Jul 2023 23:31:17 +0000
Message-ID: <240532.c1626359131@nixpkgs.nixlore.dev>
In-Reply-To: <240532@nixpkgs.nixlore.dev>
References: <240532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240532#issuecomment-1626359131
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.hercules-ci-agent` doesn't appear to build because it depends on `cachix`, which is currently broken.  Would you be able to fix `cachix`?
