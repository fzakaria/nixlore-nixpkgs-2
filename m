From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git-lfs discussion
Date: Tue, 07 Sep 2021 22:15:26 +0000
Message-ID: <136766.c914663319@nixpkgs.nixlore.dev>
In-Reply-To: <136766@nixpkgs.nixlore.dev>
References: <136766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136766#issuecomment-914663319
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example of using git-lfs while fetching the source: https://github.com/emmanuelrosa/nur-packages/blob/8ab6b8c2e08f20f52e7e97bf7e6ea13388503049/pkgs/applications/blockchains/bisq-desktop/common.nix

`fetchgit` also has an attribute called `fetchLFS` which be default is set to false. You can set it to true to have `fetchgit` use git-lfs.
