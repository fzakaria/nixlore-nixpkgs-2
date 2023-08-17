From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak posix-api
Date: Thu, 17 Aug 2023 14:22:07 +0000
Message-ID: <249745.c1682378646@nixpkgs.nixlore.dev>
In-Reply-To: <249745@nixpkgs.nixlore.dev>
References: <249745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249745#issuecomment-1682378646
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with `nix build .#haskellPackages.posix-api` (edit: and manually unbreaking the package whichever way you prefer).

Might want to have a look at reverse dependencies of posix-api, in case this unbreaks a few things.
