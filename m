From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add recommendedZstdSettings
Date: Thu, 23 Mar 2023 13:32:38 +0000
Message-ID: <213874.c1481202077@nixpkgs.nixlore.dev>
In-Reply-To: <213874@nixpkgs.nixlore.dev>
References: <213874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213874#issuecomment-1481202077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You you asked if I could write a NixOS test and I said no because I lack the motivation and time to write one for that. Since this is a none breaking chance and does not change anything for people not enabling the option there is no risk of breaking things.



> This option is not even documented in the release notes.

I don't think it is note worthy for people reading the changelog. Browsers don't have any support for zstd, yet, and adding this was mainly motivated to have compression support for nix-archives.
